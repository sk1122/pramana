#!/usr/bin/env python3
"""Fetch GST law material from taxinformation.cbic.gov.in (CBIC's tax information portal).

The portal is an Angular/JHipster app. This client sends the same requests its frontend sends
(read from the shipped main.js): an anonymous POST api/authenticate-token, whose id_token the
frontend then sends as `Authorization1: homeToken <jwt>` with a `language: en` header; list
endpoints with the frontend's own query parameters; documents from content/html/<path>
(HTML) and content/pdf/<path> (JSON with base64 PDF).

Politeness: at most one request per second, a generic User-Agent, no retries on 403/429 or
"Request Rejected" pages beyond a slow back-off; three rejections in a row stop the run.

Everything is cached under sources/gst/ and every file written is recorded in
sources/gst/manifest.jsonl with its source URL and SHA-256.

Usage:
  tools/fetch_gst.py acts            # Acts, chapters, sections (+ section HTML), amendment history
  tools/fetch_gst.py rules           # Rules, rule sections (+ HTML)
  tools/fetch_gst.py notifications   # notification lists per year and category, then texts
  tools/fetch_gst.py circulars | instructions | orders
  tools/fetch_gst.py all
"""
import base64
import hashlib
import json
import os
import re
import ssl
import subprocess
import sys
import time
import urllib.error
import urllib.parse
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(ROOT, "sources", "gst")
BASE = "https://taxinformation.cbic.gov.in/"
UA = "pramana-research/0.1"
TAX = 1000001  # GST
MANIFEST = os.path.join(SRC, "manifest.jsonl")
CTX = ssl.create_default_context(cafile="/etc/ssl/cert.pem") if os.path.exists("/etc/ssl/cert.pem") else ssl.create_default_context()


class Blocked(Exception):
    pass


class Client:
    def __init__(self):
        self.last = 0.0
        self.token = None
        self.rejects = 0
        self.log = open(os.path.join(SRC, "fetch.log"), "a")
        self.seen = set()
        if os.path.exists(MANIFEST):
            for line in open(MANIFEST):
                try:
                    self.seen.add(json.loads(line)["path"])
                except Exception:
                    pass

    def _wait(self):
        """At most one request per second across every fetch_gst.py process (a shared, locked timestamp file)."""
        import fcntl
        with open(os.path.join(SRC, ".ratelimit"), "a+") as f:
            fcntl.flock(f, fcntl.LOCK_EX)
            f.seek(0)
            try:
                last = float(f.read().strip() or 0)
            except ValueError:
                last = 0.0
            dt = time.time() - last
            if dt < 1.1:
                time.sleep(1.1 - dt)
            f.seek(0); f.truncate()
            f.write(str(time.time()))
            f.flush()
            fcntl.flock(f, fcntl.LOCK_UN)
        self.last = time.time()

    def _req(self, method, url, data=None, accept="application/json, text/plain, */*"):
        hdr = {"User-Agent": UA, "Accept": accept, "language": "en"}
        if self.token:
            hdr["Authorization1"] = "homeToken " + self.token
        status, body = 0, b""
        for attempt in range(3):
            self._wait()
            # curl, not urllib: the server omits its intermediate certificate, which the system
            # trust store used by curl on macOS resolves and Python's does not.
            cmd = ["curl", "-s", "-S", "--max-time", "90", "-X", method, "-w", "\n%{http_code}"]
            for k, v in hdr.items():
                cmd += ["-H", f"{k}: {v}"]
            if data is not None:
                cmd += ["--data-binary", "@-"]
            cmd.append(url)
            try:
                p = subprocess.run(cmd, input=data if data is not None else None, capture_output=True, timeout=120)
                out = p.stdout
                body, _, code = out.rpartition(b"\n")
                status = int(code or 0)
                if p.returncode != 0:
                    raise RuntimeError(p.stderr.decode()[:200])
            except Exception as e:  # network
                self.log.write(f"{time.ctime()} ERR {url} {e}\n")
                time.sleep(5)
                continue
            self.log.write(f"{time.ctime()} {status} {len(body)} {url}\n")
            self.log.flush()
            rejected = status in (403, 429) or b"Request Rejected" in body[:3000]
            if rejected:
                self.rejects += 1
                if self.rejects >= 3:
                    raise Blocked(url)
                time.sleep(30 * (attempt + 1))
                continue
            self.rejects = 0
            if status == 401 and self.token and attempt == 0:
                self.login()
                hdr["Authorization1"] = "homeToken " + self.token
                continue
            return status, body
        return status, body

    def login(self):
        st, body = self._req("POST", BASE + "api/authenticate-token", data=b"")
        if st == 200:
            self.token = json.loads(body)["id_token"]

    def get_json(self, path, params=None):
        url = BASE + path + (("?" + urllib.parse.urlencode(params)) if params else "")
        st, body = self._req("GET", url)
        if st != 200:
            return st, None, url
        try:
            return st, json.loads(body), url
        except Exception:
            return st, None, url

    def record(self, rel, url, data, kind):
        full = os.path.join(SRC, rel)
        os.makedirs(os.path.dirname(full), exist_ok=True)
        with open(full, "wb") as f:
            f.write(data)
        if rel not in self.seen:
            self.seen.add(rel)
            with open(MANIFEST, "a") as m:
                m.write(json.dumps({"path": rel, "url": url, "kind": kind,
                                    "sha256": hashlib.sha256(data).hexdigest(),
                                    "bytes": len(data), "fetched": time.strftime("%Y-%m-%dT%H:%M:%S")}) + "\n")

    def save_json(self, rel, path, params=None, kind="api"):
        full = os.path.join(SRC, rel)
        if os.path.exists(full):
            return json.load(open(full))
        st, js, url = self.get_json(path, params)
        if js is None:
            self.log.write(f"{time.ctime()} FAIL {st} {url}\n")
            return None
        self.record(rel, url, json.dumps(js, ensure_ascii=False, indent=1).encode(), kind)
        return js

    def save_html(self, rel, fpath, kind):
        """content/html/<fpath>; returns True if saved/present."""
        full = os.path.join(SRC, rel)
        if os.path.exists(full):
            return True
        url = BASE + "content/html/" + urllib.parse.quote(fpath.replace("\\", "/"), safe="/()")
        st, body = self._req("GET", url, accept="text/html, */*")
        if st != 200 or not body or body.lstrip()[:15].lower().startswith(b"<!doctype html") and b"app-root" in body[:5000]:
            self.log.write(f"{time.ctime()} NOHTML {st} {url}\n")
            return False
        self.record(rel, url, body, kind)
        return True

    def save_pdf(self, rel, fpath, kind):
        full = os.path.join(SRC, rel)
        if os.path.exists(full):
            return True
        url = BASE + "content/pdf/" + urllib.parse.quote(fpath.replace("\\", "/"), safe="/()")
        st, body = self._req("GET", url)
        if st != 200:
            return False
        try:
            data = base64.b64decode(json.loads(body)["data"])
        except Exception:
            return False
        if not data.startswith(b"%PDF"):
            return False
        self.record(rel, url, data, kind)
        return True


def slug(s):
    return re.sub(r"[^A-Za-z0-9._-]+", "_", str(s)).strip("_")[:80]


def ext_of(p):
    return (p or "").rsplit(".", 1)[-1].lower() if p and "." in p else ""


def fetch_doc(c, base_rel, rec, kind):
    """Fetch HTML and (if PDF only) PDF for a record carrying contentFilePath / contentHtmlFilePath."""
    got = False
    for key in ("contentHtmlFilePath", "contentFilePath", "docFilePath"):
        p = rec.get(key)
        if not p:
            continue
        e = ext_of(p)
        if e in ("html", "htm"):
            got = c.save_html(base_rel + ".html", p, kind) or got
        elif e == "pdf" and not got:
            got = c.save_pdf(base_rel + ".pdf", p, kind) or got
    return got


# ---------------------------------------------------------------- Acts and Rules

def do_acts(c):
    acts = c.save_json("acts/acts.json", f"api/cbic-act-msts/fetchActs/{TAX}")
    if not acts:
        print("acts list failed"); return
    for a in acts:
        aid = a["id"]
        d = f"acts/{aid}"
        fetch_doc(c, f"{d}/full", a, "act-full")
        c.save_json(f"{d}/chapters.json", f"api/cbic-act-chapter-msts/chapterListByActId/{aid}")
        secs = c.save_json(f"{d}/sections.json", f"api/cbic-act-section-msts/viewAllSectionByActId/{aid}")
        if a.get("contentId"):
            c.save_json(f"{d}/history.json", f"api/cbic-amendment-doc-histories/fetchHistoryByTaxId/{TAX}/{a['contentId']}")
        for s in secs or []:
            fetch_doc(c, f"{d}/sec/{s['id']}", s, "act-section")
        print("act", aid, a.get("actName"), len(secs or []))


def do_rules(c):
    rules = c.save_json("rules/rules.json", f"api/cbic-rule-msts/fetchRules/{TAX}")
    if not rules:
        print("rules list failed"); return
    for r in rules:
        rid = r["id"]
        d = f"rules/{rid}"
        fetch_doc(c, f"{d}/full", r, "rule-full")
        secs = c.save_json(f"{d}/sections.json", f"api/cbic-rule-section-msts/viewBySectionAllRules/{rid}")
        if r.get("contentId"):
            c.save_json(f"{d}/history.json", f"api/cbic-amendment-doc-histories/fetchHistoryByTaxId/{TAX}/{r['contentId']}")
        for s in secs or []:
            fetch_doc(c, f"{d}/sec/{s['id']}", s, "rule-section")
        print("rule", rid, r.get("ruleName"), len(secs or []))


# ---------------------------------------------------------------- dated documents

KINDS = {
    "notifications": ("api/cbic-notification-msts", "fetchCategory/{tax}", "fetchNotificationByYearAndCategory"),
    "circulars": ("api/cbic-circular-msts", "fetchCircularCategory/{tax}", "fetchCircularByYearCategory"),
    "instructions": ("api/cbic-instruction-msts", "instuction-category/{tax}", "fetch-instructions-year-category"),
    "orders": ("api/cbic-order-msts", "order-category/{tax}", "fetch-orders-year-category"),
}


def cat_names(js):
    out = []
    for x in js or []:
        if isinstance(x, str):
            out.append(x)
        elif isinstance(x, dict):
            for k in ("category", "notificationCategory", "circularCategory", "instructionCategory",
                      "orderCategory", "categoryName", "name"):
                if x.get(k):
                    out.append(x[k]); break
    return out


def do_dated(c, kind, years=None, docs=True):
    res, catp, listp = KINDS[kind]
    cats = c.save_json(f"{kind}/categories.json", f"{res}/{catp.format(tax=TAX)}")
    names = cat_names(cats) or [None]
    if os.environ.get("GST_CATS"):      # e.g. GST_CATS="Central Tax (Rate)|Integrated Tax": only these categories
        names = [n for n in names if n in os.environ["GST_CATS"].split("|")]
    print(kind, "categories:", names)
    years = years or range(2017, 2027)
    for cat in names:
        for y in years:
            page, allrecs = 0, []
            while True:
                rel = f"{kind}/list/{slug(cat)}/{y}-p{page}.json"
                q = {"year": y, "page": page, "size": 100, "taxId": TAX}
                if cat:
                    q["category"] = cat
                js = c.save_json(rel, f"{res}/{listp}", q)
                if not js:
                    break
                allrecs += js
                if len(js) < 100:
                    break
                page += 1
            print(kind, cat, y, len(allrecs))
            if not docs:
                continue
            for r in allrecs:
                fetch_doc(c, f"{kind}/{y}/{slug(cat)}/{r['id']}", r, kind[:-1])
                if kind in ("notifications", "circulars") and str(r.get("isHistory") or "").upper() == "Y":
                    hp = "fetchNotificationHistory" if kind == "notifications" else "fetchCircularHistory"
                    c.save_json(f"{kind}/history/{r['contentId']}.json", f"{res}/{hp}/{r['contentId']}")


def main():
    what = sys.argv[1:] or ["all"]
    c = Client()
    c.login()
    if not c.token:
        print("no token; continuing without")
    try:
        if "acts" in what or "all" in what:
            do_acts(c)
        if "rules" in what or "all" in what:
            do_rules(c)
        for k in KINDS:
            if k in what or "all" in what:
                do_dated(c, k)
            elif k + "-lists" in what:
                do_dated(c, k, docs=False)
    except Blocked as b:
        print("BLOCKED: stopping at", b)
        sys.exit(2)


if __name__ == "__main__":
    main()
