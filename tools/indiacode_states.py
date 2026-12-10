"""Download the official State Act PDFs from India Code (DSpace REST at indiacode.gov.in), State by State.

    python3 tools/indiacode_states.py data/indiacode-states.json sources/indiacode-states

Each State's "Acts" collection (in force) goes to <out>/<state-slug>/, with a MANIFEST.tsv per State. Resumable;
sequential, at least 1.5 s between requests."""
import json, os, re, sys, time, hashlib, subprocess, urllib.request, urllib.error, urllib.parse

API = "https://indiacode.gov.in/server/api"
UA = "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0 Safari/537.36"
STATES, OUT0 = sys.argv[1], sys.argv[2]
OUT = OUT0
CACHE = os.path.join(OUT0, ".cache")
os.makedirs(CACHE, exist_ok=True)
_last = [0.0]


def get(url, binary=False, tries=8):
    delay = 5
    for i in range(tries):
        wait = 1.5 - (time.time() - _last[0])
        if wait > 0:
            time.sleep(wait)
        _last[0] = time.time()
        try:
            req = urllib.request.Request(url, headers={"User-Agent": UA, "Accept": "*/*" if binary else "application/json"})
            with urllib.request.urlopen(req, timeout=180) as r:
                data = r.read()
            return data if binary else json.loads(data)
        except (urllib.error.URLError, TimeoutError, ConnectionError, json.JSONDecodeError, OSError) as e:
            code = getattr(e, "code", None)
            if code == 404:
                raise
            log(f"  retry {i+1} {url} -> {e}")
            time.sleep(delay)
            delay = min(delay * 2, 120)
    raise RuntimeError(f"gave up {url}")


def log(s):
    print(time.strftime("%H:%M:%S"), s, flush=True)


def cached(name, fn):
    p = os.path.join(CACHE, name)
    if os.path.exists(p):
        return json.load(open(p))
    v = fn()
    json.dump(v, open(p + ".tmp", "w"))
    os.replace(p + ".tmp", p)
    return v


def list_coll(uuid):
    items, page = [], 0
    while True:
        def f(page=page):
            return get(f"{API}/discover/search/objects?scope={uuid}&dsoType=ITEM&size=100&page={page}&sort=dc.title,ASC")
        d = cached(f"list_{uuid}_{page}.json", f)
        sr = d["_embedded"]["searchResult"]
        for ob in sr["_embedded"]["objects"]:
            o = ob["_embedded"]["indexableObject"]
            items.append({"uuid": o["uuid"], "handle": o["handle"], "name": o["name"],
                          "md": {k: [x["value"] for x in v] for k, v in o["metadata"].items()
                                 if k not in ("dc.description.abstract", "dc.legislation.history", "dc.identifier.preamble_description")}})
        page += 1
        if page >= sr["page"]["totalPages"]:
            return items


def bitstreams(uuid):
    def f():
        d = get(f"{API}/core/items/{uuid}/bundles?embed=bitstreams&size=50")
        out = []
        for b in d["_embedded"]["bundles"]:
            for s in b["_embedded"]["bitstreams"]["_embedded"]["bitstreams"]:
                out.append({"bundle": b["name"], "uuid": s["uuid"], "name": s["name"], "size": s["sizeBytes"],
                            "md5": (s.get("checkSum") or {}).get("value"),
                            "desc": [x["value"] for x in s["metadata"].get("dc.description", [])]})
        return out
    return cached(f"bs_{uuid}.json", f)


def slugify(t):
    return re.sub(r"[^a-z0-9]+", "-", t.lower()).strip("-")


HINDI = re.compile(r"hindi|[_-]h\.pdf$|^h\d", re.I)


def pick_pdf(bs):
    pdfs = [b for b in bs if b["bundle"] == "ORIGINAL" and b["name"].lower().endswith(".pdf")]
    if not pdfs:
        return None, []
    eng = [b for b in pdfs if not HINDI.search(b["name"]) and not any("hindi" in d.lower() for d in b["desc"])]
    cand = eng or pdfs
    # prefer the canonical A<year>-<no>.pdf name, then largest
    canon = [b for b in cand if re.match(r"^a\d{4}-\w+\.pdf$", b["name"], re.I)]
    best = (canon or sorted(cand, key=lambda b: -b["size"]))[0]
    return best, [b for b in pdfs if b is not best]


def text_ok(txt_path, pdf_path):
    try:
        t = open(txt_path, encoding="utf-8", errors="replace").read()
    except OSError:
        return False, 0, 0
    alnum = sum(c.isalnum() for c in t)
    pages = max(1, t.count("\f"))
    return (alnum >= 500 and alnum / pages >= 150), alnum, pages


def main():
    global OUT
    for st in json.load(open(STATES)):
        coll = [(u, n, "") for u, n in st["colls"] if n == "Acts"]
        OUT = os.path.join(OUT0, slugify(st["state"]))
        os.makedirs(OUT, exist_ok=True)
        log(f"== {st['state']}")
        one(coll)
    log("ALL DONE")


def one(COLLS):
    rows, seen = [], {}
    for cuuid, label, sub in COLLS:
        items = list_coll(cuuid)
        log(f"{label}: {len(items)} items")
        os.makedirs(os.path.join(OUT, sub), exist_ok=True)
        for n, it in enumerate(items):
            md = it["md"]
            title = re.sub(r"\s+", " ", it["name"]).strip()
            year = (md.get("dc.date.act_year") or [""])[0]
            no = (md.get("dc.identifier.act_number") or [""])[0]
            if not year:
                m = re.search(r",?\s*(\d+[A-Z]?) of (\d{4})", title)
                if m:
                    no, year = m.group(1), m.group(2)
                else:
                    year = (md.get("dc.date.issued") or [""])[0][:4]
            act_no = f"{no} of {year}" if no and year else ""
            notes = []
            if label != "Acts":
                notes.append(f"collection={label}")
            if (md.get("dc.identifier.repealed") or ["false"])[0].lower() == "true":
                notes.append("REPEALED(flag)")
            m = re.search(r"\((Rep\.[^)]*)\)", title)
            if m:
                notes.append("REPEALED: " + m.group(1))
            ed = (md.get("dc.date.enact_date") or [""])[0]
            if ed:
                notes.append(f"enacted={ed}")
            base = slugify(title)
            slug = base
            key = (sub, slug)
            if key in seen:
                slug = f"{base}-{slugify(act_no) or it['handle'].split('/')[-1]}"
                if (sub, slug) in seen:
                    slug = f"{base}-{it['handle'].split('/')[-1]}"
            seen[(sub, slug)] = 1
            relslug = os.path.join(sub, slug) if sub else slug
            handle_url = f"https://indiacode.gov.in/handle/{it['handle']}"
            row = dict(slug=relslug, title=title, act_no=act_no, year=year, handle_url=handle_url,
                       pdf_url="", sha256="", bytes="", text_ok="no", notes=notes)
            rows.append(row)
            try:
                bs = bitstreams(it["uuid"])
            except Exception as e:
                notes.append(f"FAIL bundles: {e}")
                log(f"FAIL bundles {title}: {e}")
                continue
            best, others = pick_pdf(bs)
            if not best:
                notes.append("FAIL no PDF bitstream")
                continue
            if others:
                notes.append("other_pdfs=" + ",".join(o["name"] for o in others))
            row["pdf_url"] = f"{API}/core/bitstreams/{best['uuid']}/content"
            notes.append(f"file={best['name']}")
            pdf = os.path.join(OUT, relslug + ".pdf")
            txt = os.path.join(OUT, relslug + ".txt")
            rec = os.path.join(CACHE, f"dl_{best['uuid']}.json")
            want = json.load(open(rec))["bytes"] if os.path.exists(rec) else None
            if not (want and os.path.exists(pdf) and os.path.getsize(pdf) == want):
                try:
                    data = get(row["pdf_url"], binary=True)
                except Exception as e:
                    notes.append(f"FAIL download: {e}")
                    log(f"FAIL download {title}: {e}")
                    continue
                tmp = f"{pdf}.{os.getpid()}.part"
                with open(tmp, "wb") as f:
                    f.write(data)
                os.replace(tmp, pdf)
                json.dump({"bytes": len(data), "md5_match": hashlib.md5(data).hexdigest() == best["md5"]}, open(rec, "w"))
                log(f"[{label} {n+1}/{len(items)}] {relslug} {len(data)}")
            data = open(pdf, "rb").read()
            if not json.load(open(rec)).get("md5_match", True):
                notes.append(f"served PDF differs from repository original (size {best['size']}, md5 {best['md5']}); India Code watermarks downloads")
            row["sha256"] = hashlib.sha256(data).hexdigest()
            row["bytes"] = str(len(data))
            ft = subprocess.run(["file", "-b", pdf], capture_output=True, text=True).stdout.strip()
            if not ft.startswith("PDF"):
                notes.append(f"FAIL not a PDF: {ft[:60]}")
                continue
            if not os.path.exists(txt) or os.path.getmtime(txt) < os.path.getmtime(pdf):
                r = subprocess.run(["pdftotext", "-layout", pdf, txt], capture_output=True, text=True, timeout=600)
                if r.returncode:
                    notes.append(f"pdftotext rc={r.returncode}")
            ok, alnum, pages = text_ok(txt, pdf)
            t = open(txt, encoding="utf-8", errors="replace").read()
            dev = sum("\u0900" <= c <= "\u097f" for c in t)
            lat = sum(c.isascii() and c.isalpha() for c in t)
            if dev > lat * 0.2:
                notes.append(f"WARN text mostly Devanagari (dev={dev} latin={lat}); may be Hindi")
            row["text_ok"] = "yes" if ok else "no"
            notes.append(f"pages={pages} alnum={alnum}")
        write_manifest(rows)
    write_manifest(rows)


def write_manifest(rows):
    cols = ["slug", "title", "act_no", "year", "handle_url", "pdf_url", "sha256", "bytes", "text_ok", "notes"]
    p = os.path.join(OUT, "MANIFEST.tsv")
    with open(p + ".tmp", "w") as f:
        f.write("\t".join(cols) + "\n")
        for r in rows:
            vals = [("; ".join(r[c]) if c == "notes" else str(r[c])) for c in cols]
            f.write("\t".join(v.replace("\t", " ").replace("\n", " ") for v in vals) + "\n")
    os.replace(p + ".tmp", p)


if __name__ == "__main__":
    main()
