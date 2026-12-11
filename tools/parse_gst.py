#!/usr/bin/env python3
"""Parse the GST material fetched by tools/fetch_gst.py into dated, linked, structured data.

    python3 tools/parse_gst.py

Inputs: sources/gst/ (see sources/gst/manifest.jsonl for the URL of every file).
Outputs:
  build/gst/acts/<id>.json   each GST Act in the format tools/refs.py reads (sections, sub-section paths, text)
  build/gst/refs-acts.json   tools/refs.py run over those Acts: references within and across the GST Acts
  build/gst-acts.json        Acts and Rules: sections/rules, sub-section paths, amendment footnotes (which Act
                             changed what, and from when), and every reference with whether it resolves
  build/gst-notifications.json  notifications: number/year, type, date, empowering provisions (resolved against the
                             Acts and Rules), notifications amended / rescinded / cited, text
  build/gst-circulars.json   circulars, instructions and orders: number, date, subject, provisions cited, text
  build/gst-summary.json     counts and resolution rates

Text comes from the portal's HTML where it has HTML (Acts, Rules) and from the PDF via pdftotext otherwise
(notifications, circulars). Nothing here is a finding about the law: what does not resolve is a list to check
against the official text.
"""
import html
import json
import re
import subprocess
import sys
from collections import Counter, defaultdict
from html.parser import HTMLParser
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "sources" / "gst"
BUILD = ROOT / "build"
GB = BUILD / "gst"

# CBIC act id -> (our id, short name). The J&K extension Acts and amending Acts are recorded, not parsed.
ACTS = {1000006: ("cgst", "CGST Act"), 1000015: ("igst", "IGST Act"), 1000016: ("utgst", "UTGST Act"),
        1000013: ("gstcomp", "GST (Compensation to States) Act")}
# Rules: ruleCategory or name -> our id; the Act whose sections "the Act" means in them
RULES = [(r"^Central Goods and Services Tax Rules", "cgstr", "cgst"),
         (r"^Integrated Goods and Services Tax Rules", "igstr", "igst"),
         (r"^Union Territory Goods and Services Tax Rules", "utgstr", "utgst"),
         (r"Compensation", "compr", "gstcomp")]

TITLE_ALIASES = {
    "central goods and services tax act": "cgst", "cgst act": "cgst",
    "integrated goods and services tax act": "igst", "igst act": "igst",
    "union territory goods and services tax act": "utgst", "utgst act": "utgst",
    "goods and services tax (compensation to states) act": "gstcomp",
    "goods and services tax compensation to states act": "gstcomp",
    "central goods and services tax rules": "cgstr", "cgst rules": "cgstr",
    "integrated goods and services tax rules": "igstr", "igst rules": "igstr",
}


def act_key(name):
    n = re.sub(r"\s+", " ", (name or "").lower()).strip()
    n = re.sub(r",?\s*\d{4}.*$", "", n).strip()
    n = re.sub(r"^the\s+", "", n)
    return TITLE_ALIASES.get(n)


# ------------------------------------------------------------------ HTML to paragraphs

BLOCK = {"p", "div", "br", "li", "tr", "h1", "h2", "h3", "h4", "h5", "h6", "table", "td", "th"}


class Paras(HTMLParser):
    """Paragraphs of text, each tagged as body or footnote. <del> (struck text) and <sup> markers are dropped from
    the body; a <sup>N</sup> marker becomes ⁽N⁾ so footnotes can be tied back to the words they annotate."""

    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.out, self.cur, self.foot_depth, self.depth = [], [], None, 0
        self.skip = 0
        self.sup = False
        self.stack = []

    def flush(self):
        t = re.sub(r"\s+", " ", "".join(self.cur)).strip()
        if t:
            self.out.append((t, self.foot_depth is not None))
        self.cur = []

    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        if tag in ("br",):
            self.flush(); return
        self.depth += 1
        self.stack.append(tag)
        if tag in ("del", "style", "script", "s", "strike"):
            self.skip += 1
        if tag == "sup":
            self.sup = True
            self.cur.append("⁽")
        if tag in BLOCK:
            self.flush()
        if "footnote" in (a.get("class") or "") and self.foot_depth is None:
            self.flush()
            self.foot_depth = self.depth

    def handle_endtag(self, tag):
        if tag == "br":
            return
        if tag in ("del", "style", "script", "s", "strike") and self.skip:
            self.skip -= 1
        if tag == "sup":
            self.sup = False
            self.cur.append("⁾")
        if tag in BLOCK:
            self.flush()
        if self.foot_depth is not None and self.depth == self.foot_depth and tag in ("div", "p", "span"):
            # the footnote container closes; a <p class="footnotedescription"> is one footnote
            self.flush()
            self.foot_depth = None
        self.depth -= 1
        if self.stack:
            self.stack.pop()

    def handle_data(self, d):
        if not self.skip:
            self.cur.append(d)


FOOT_START = re.compile(r"^(?:\*+\s*\.?\s*(?:Enforced|Brought|w\.?\s*e\.?\s*f|Came|Comes)|"
                        r"\d{1,3}\s*\.\s*(?:Substituted|Inserted|Omitted|Added|Renumbered|Re-?numbered|Brought|Amended|"
                        r"Deleted|Words|Prior|Before|Vide|w\.e\.f|Earlier|Notification|Corrected|Original))", re.I)


def html_paras(raw):
    p = Paras()
    p.feed(raw.decode("utf-8", "replace") if isinstance(raw, bytes) else raw)
    p.flush()
    body, foot, in_foot = [], [], False
    for t, f in p.out:
        t = t.replace(" ", " ").strip()
        t = re.sub(r"⁽\s*⁾", "", t)
        t = re.sub(r"⁽\s*([^⁾]*?)\s*⁾", r"⁽\1⁾", t)
        if not t or t in ("⁽*⁾",):
            continue
        if f or in_foot or (body and FOOT_START.match(t) and not re.match(r"^\(", t)):
            # once footnotes begin they run to the end
            if FOOT_START.match(t) or f:
                in_foot = True
            if in_foot:
                foot.append(t)
                continue
        body.append(t)
    return body, foot


# ------------------------------------------------------------------ footnotes: amendment history

MONTHS = {m: i + 1 for i, m in enumerate(["jan", "feb", "mar", "apr", "may", "jun", "jul", "aug", "sep", "oct", "nov", "dec"])}


def parse_date(s):
    s = s.strip()
    m = re.search(r"(\d{1,2})[./-](\d{1,2})[./-](\d{4})", s)
    if m:
        return f"{m.group(3)}-{int(m.group(2)):02d}-{int(m.group(1)):02d}"
    m = re.search(r"(\d{1,2})(?:st|nd|rd|th)?\s*(?:day\s+of\s+)?([A-Za-z]{3})[a-z]*\.?,?\s*(\d{4})", s)
    if m and m.group(2).lower()[:3] in MONTHS:
        return f"{m.group(3)}-{MONTHS[m.group(2).lower()[:3]]:02d}-{int(m.group(1)):02d}"
    return None


AMEND_BY = re.compile(r"\b(?:by|vide)\s+(?:s\.|section|sec\.?|clause|para(?:graph)?\.?|rule)?\s*([\dA-Za-z()]+)?\s*(?:of|,)?\s*"
                      r"(?:the\s+)?((?:The\s+)?[A-Z][\w().,&' -]*?(?:Act|Ordinance|Order|Notification|Rules)[,\s]*(?:No\.?\s*\d+\s*)?,?\s*\d{4})",
                      re.I)
NOTIF_NO = re.compile(r"\b(?:Notification|Notfn\.?|Ntfn\.?)\s*(?:No\.?)?\s*(\d{1,3})\s*/\s*(\d{4})\s*[-–—]?\s*"
                      r"((?:Central|Integrated|Union\s+Territory|Compensation)\s*(?:Tax|Cess)?\s*(?:\(\s*Rate\s*\))?)", re.I)


def canon_instrument(s):
    s = re.sub(r"\s+", " ", s).strip(" .,")
    s = re.sub(r"^(?:.*?\b(?:of|by)\s+)?(?:The|the)\s+(?=[A-Z])", "", s)
    s = re.sub(r"^T\s+\(", "CGST (", s)
    s = re.sub(r"\bCGST\b", "Central Goods and Services Tax", s)
    s = re.sub(r"\bIGST\b", "Integrated Goods and Services Tax", s)
    s = re.sub(r"\bAnd\b", "and", s)
    m = re.search(r"Finance\s*(?:Act\s*)?\(\s*No\.?\s*(\d+)(?:\s*of\s*\d{4})?\s*\)\s*Act,?\s*(\d{4})", s)
    if m:
        return f"Finance (No. {m.group(1)}) Act, {m.group(2)}"
    m = re.search(r"^Finance\s+Act,?\s*(\d{4})$", s)
    if m:
        return f"Finance Act, {m.group(1)}"
    return s


def parse_footnote(t):
    m = re.match(r"^(\*+|\d{1,3})\s*\.?\s*(.*)$", t)
    num, rest = (m.group(1), m.group(2)) if m else ("", t)
    action = None
    ma = re.match(r"^(Substituted|Inserted|Omitted|Added|Renumbered|Re-numbered|Enforced|Amended|Deleted|Brought into force)",
                  rest, re.I)
    if ma:
        action = ma.group(1).capitalize()
    elif re.search(r"\bsubstituted\b", rest, re.I):
        action = "Substituted"
    elif re.search(r"\binserted\b", rest, re.I):
        action = "Inserted"
    elif re.search(r"\bomitted\b", rest, re.I):
        action = "Omitted"
    wef = None
    mw = re.search(r"w\.?\s*e\.?\s*f\.?\s*:?\s*([^)\-;]{6,40})", rest, re.I)
    if mw:
        wef = parse_date(mw.group(1))
    by = None
    mb = AMEND_BY.search(rest)
    if mb:
        by = {"provision": mb.group(1), "instrument": re.sub(r"\s+", " ", mb.group(2)).strip(" ,")}
    nn = [f"{a}/{b}-{canon_cat(c)}" for a, b, c in NOTIF_NO.findall(rest)]
    return {"mark": num, "action": action, "wef": wef, "by": by, "notifications": nn, "text": t}


# ------------------------------------------------------------------ sub-section structure

ROMAN = {"i", "ii", "iii", "iv", "v", "vi", "vii", "viii", "ix", "x", "xi", "xii", "xiii", "xiv", "xv", "xvi", "xvii", "xviii",
         "xix", "xx", "xxi", "xxii", "xxiii", "xxiv", "xxv"}
LABEL = re.compile(r"^[\[\s*]*(?:⁽[\w*]+⁾\s*\[?\s*)*\((\d{1,3}[A-Z]{0,3}|[a-z]{1,5}|[A-Z]{1,2})\)\s*")


def is_roman(s):
    """i..xxv, and inserted ones such as (ia), (iia)."""
    return bool(re.fullmatch(r"(?:x{0,2})(?:i{1,3}|iv|v|vi{1,3}|ix)?[a-h]?", s)) and s[0] in "ivx" and \
        re.fullmatch(r"[ivx]+[a-h]?", s) is not None


RLIST = ["i", "ii", "iii", "iv", "v", "vi", "vii", "viii", "ix", "x", "xi", "xii", "xiii", "xiv", "xv", "xvi", "xvii",
         "xviii", "xix", "xx", "xxi", "xxii", "xxiii", "xxiv", "xxv", "xxvi", "xxvii", "xxviii", "xxix", "xxx"]


def rbase(x):
    if x in RLIST:
        return x, ""
    m = re.fullmatch(r"([ivx]+)([a-h])", x)
    return (m.group(1), m.group(2)) if m and m.group(1) in RLIST else (None, None)


def follows(prev, lab):
    """lab can come right after prev in one list: b after a/aa/ab, ba after b, ii after i/ia, ia after i."""
    if not prev or not lab:
        return False
    if re.fullmatch(r"[a-z]{1,2}", lab) and re.fullmatch(r"[a-z]{1,3}", prev):
        if len(lab) == 1 and ord(lab) - ord(prev[0]) == 1:
            return True
        if len(lab) == 2 and lab[0] == prev[0] and (len(prev) == 1 or lab[1] > prev[1]):
            return True
    pb, ps = rbase(prev)
    lb, ls = rbase(lab)
    if pb and lb:
        if ls == "" and RLIST.index(lb) == RLIST.index(pb) + 1:
            return True
        if ls and lb == pb and ls > ps:
            return True
    return False


def clean(t):
    t = re.sub(r"⁽[^⁾]*⁾", "", t)
    t = re.sub(r"\[\s*\*+\s*\]", "", t)
    t = t.replace("[", "").replace("]", "")
    t = re.sub(r"\bsub\s+(sections?|clauses?|rules?)\b", r"sub-\1", t)
    return re.sub(r"\s+", " ", t).strip()


def structure(paras, unit_word):
    """paras: body paragraphs after the heading. Returns subs [{path, kind, label, text}] in refs.py's path style:
    (1), (1)(a), (1)(a)(i), (1)/proviso, (1)/proviso#2, (1)/proviso(a), (1)/expl1."""
    subs = []
    sub = clause = subclause = None
    mode, anchor = "main", ""
    prov_count = defaultdict(int)
    expl_count = defaultdict(int)
    main_clause = main_sub = None

    def path():
        if mode == "main":
            return "".join(f"({x})" for x in (sub, clause, subclause) if x)
        return anchor + "".join(f"({x})" for x in (clause, subclause) if x)

    split = []
    for raw in paras:
        # "(8) (a) where ...": two labels opening one paragraph; ". (1A) where ...": a unit run into the last one
        mm = re.match(r"^([\[\s*]*(?:⁽[\w*]+⁾\s*\[?\s*)*\(\w{1,5}\))\s*(\((?:[a-z]{1,4}|[A-Z])\)\s.*)$", raw)
        if mm:
            split += [mm.group(1), mm.group(2)]
            continue
        split += re.split(r"(?<=[.;:])\s+(?=(?:⁽[\w*]+⁾\s*\[?\s*)*\(\d{1,3}[A-Z]{1,3}\)\s+[A-Za-z\"“])", raw)
    for raw in split:
        t = raw
        m = LABEL.match(t)
        low = clean(t)
        if re.match(r"^\s*(?:⁽[\w*]+⁾\s*\[?\s*)*Provided\b", t):
            base = f"({sub})" if sub else ""
            prov_count[base] += 1
            k = prov_count[base]
            anchor = base + "/proviso" + (f"#{k}" if k > 1 else "")
            mode, clause, subclause = "proviso", None, None
            subs.append({"path": anchor, "kind": "proviso", "label": "", "text": low})
            continue
        me = re.match(r"^\s*(?:⁽[\w*]+⁾\s*\[?\s*)*Explanation\s*(\d*|[IVX]+)?\b", t)
        if me:
            base = f"({sub})" if sub else ""
            expl_count[base] += 1
            n = me.group(1) if me.group(1) and me.group(1).isdigit() else str(expl_count[base])
            anchor = base + f"/expl{n}"
            mode, clause, subclause = "expl", None, None
            subs.append({"path": anchor, "kind": "explanation", "label": n, "text": low})
            continue
        if not m:
            if subs:
                subs[-1]["text"] = (subs[-1]["text"] + " " + low).strip()
            else:
                subs.append({"path": "", "kind": "body", "label": "", "text": low})
            continue
        lab = m.group(1)
        if re.fullmatch(r"\d+[A-Z]*", lab):
            sub, clause, subclause, mode, anchor = lab, None, None, "main", ""
            main_clause = main_sub = None
            kind = "subsection"
        elif re.fullmatch(r"[A-Z]{1,2}", lab):
            # (A), (B): items below a sub-clause; recorded under the current path
            p = path() + f"({lab})"
            subs.append({"path": p, "kind": "item", "label": lab, "text": low})
            continue
        else:
            kind = None
            if clause and follows(clause, lab):
                clause, subclause, kind = lab, None, "clause"
            elif subclause and follows(subclause, lab):
                subclause, kind = lab, "subclause"
            elif mode != "main" and main_clause and follows(main_clause, lab) and not (lab in ("a", "i") and clause is None):
                mode, anchor = "main", ""
                clause, subclause, kind = lab, None, "clause"
            elif mode != "main" and main_sub and follows(main_sub, lab) and clause is None:
                mode, anchor = "main", ""
                clause, subclause, kind = main_clause, lab, "subclause"
            elif clause is None:
                clause, subclause, kind = lab, None, "clause"
            elif lab == "i" or (is_roman(lab) and not is_roman(clause)):
                subclause, kind = lab, "subclause"
            else:
                clause, subclause, kind = lab, None, "clause"
        subs.append({"path": path(), "kind": kind, "label": lab, "text": low})
        if mode == "main":
            main_clause, main_sub = clause, subclause
    # a path printed twice (an inserted unit with the same label) gets #2, as refs.py expects
    seen = Counter()
    for s in subs:
        seen[s["path"]] += 1
        if seen[s["path"]] > 1 and s["path"]:
            s["path"] = s["path"] + f"#{seen[s['path']]}"
    return subs


HEAD = re.compile(r"^\s*(?:⁽[^⁾]*⁾\s*)*\[?\s*(?:⁽[^⁾]*⁾\s*)*(Section|Rule|SECTION|RULE)\s+(\d{1,3}\s*[A-Z]{0,3})\s*\.?\s*[-–—:.]*\s*(.*)$")


def parse_unit(raw_html, unit_word, num_hint, name_hint):
    body, foot = html_paras(raw_html)
    heading, rest = name_hint or "", body
    # the heading paragraph: "Section 2. Definitions.-" (may share the paragraph with the first words)
    for i, t in enumerate(body[:4]):
        m = HEAD.match(t)
        if m and not m.group(3).strip() and i + 1 < len(body) and HEAD.match(body[i + 1]):
            continue    # the page <title>, then the real heading
        if m:
            after = m.group(3)
            # heading ends at ".-" / ".—" ; anything after is the first words
            mh = re.match(r"^(.*?[.:])\s*[-–—]+\s*(.*)$", after)
            if mh:
                heading = clean(mh.group(1)) or heading
                first = mh.group(2).strip()
            else:
                heading, first = clean(after) or heading, ""
            rest = ([first] if first else []) + body[i + 1:]
            break
    subs = structure(rest, unit_word)
    marks = sorted(set(re.findall(r"⁽(\d{1,3}|\*)⁾", " ".join(body))), key=lambda x: (x == "*", int(x) if x.isdigit() else 0))
    foots = [parse_footnote(f) for f in foot if re.match(r"^(\*+|\d{1,3})\s*\.?", f)]
    # footnotes that continue onto a second paragraph
    return {"heading": heading.rstrip(".-–— ").strip(), "subs": subs, "footnotes": foots, "marks": marks,
            "text": " ".join(clean(t) for t in rest)}


def num_of(s):
    m = re.search(r"(\d{1,3})\s*([A-Z]{0,3})\b", s or "")
    return (m.group(1) + m.group(2)) if m else None


def load_json(p):
    p = SRC / p
    return json.load(open(p)) if p.exists() else None


def manifest():
    out = {}
    if (SRC / "manifest.jsonl").exists():
        for line in open(SRC / "manifest.jsonl"):
            r = json.loads(line)
            out[r["path"]] = r
    return out


MAN = manifest()


def roman_chapter(s):
    m = re.search(r"\b([IVXL]+[A-Z]?)\b", s or "")
    return m.group(1) if m else (s or "").strip()


def parse_acts():
    acts_list = load_json("acts/acts.json") or []
    out, all_acts = {}, []
    for a in acts_list:
        rec = {"cbic_id": a["id"], "title": a.get("actName"), "enacted": (a.get("issueDt") or "")[:10] or None,
               "last_amended_on_portal": (a.get("amendDt") or "")[:10] or None,
               "full_text_html": a.get("contentHtmlFilePath"), "full_text_pdf": a.get("contentFilePath")}
        all_acts.append(rec)
        if a["id"] not in ACTS:
            continue
        aid, short = ACTS[a["id"]]
        chapters = load_json(f"acts/{a['id']}/chapters.json") or []
        secs = load_json(f"acts/{a['id']}/sections.json") or []
        hist = load_json(f"acts/{a['id']}/history.json") or []
        chmap = {c["id"]: c for c in chapters}
        sections, missing = [], []
        for s in secs:
            n = num_of(s.get("sectionNo"))
            if not n:
                continue
            f = SRC / f"acts/{a['id']}/sec/{s['id']}.html"
            ch = chmap.get((s.get("chapterId") or {}).get("id"), {})
            chnum = roman_chapter(ch.get("chapterNo"))
            if not f.exists():
                missing.append(n)
                sections.append({"num": n, "chapter": chnum, "heading": s.get("sectionName") or "", "subs": [],
                                 "footnotes": [], "text": "", "missing_text": True, "cbic_id": s["id"]})
                continue
            u = parse_unit(f.read_bytes(), "section", n, s.get("sectionName"))
            src = MAN.get(f"acts/{a['id']}/sec/{s['id']}.html", {}).get("url")
            omitted = bool(re.match(r"^\W*(?:omitted|\*+)\W*$", u["text"] or "", re.I)) or \
                (len(u["text"]) < 40 and re.search(r"omitted", u["text"] or "", re.I) is not None)
            sections.append({"num": n, "chapter": chnum, "heading": s.get("sectionName") or u["heading"],
                             "subs": u["subs"] or [{"path": "", "kind": "body", "label": "", "text": u["text"]}],
                             "footnotes": u["footnotes"], "text": u["text"], "omitted": omitted, "source": src,
                             "cbic_id": s["id"]})
        # amendment trail: which instrument changed which sections, and from when (from the footnotes)
        trail = defaultdict(lambda: {"sections": [], "actions": Counter(), "wef": set()})
        for x in sections:
            for f in x.get("footnotes", []):
                if not f.get("by") or f.get("action") == "Enforced":
                    continue
                ins = canon_instrument(f["by"]["instrument"])
                t = trail[ins]
                if x["num"] not in t["sections"]:
                    t["sections"].append(x["num"])
                t["actions"][f.get("action") or "?"] += 1
                if f.get("wef"):
                    t["wef"].add(f["wef"])
        amended_by = {k: {"sections": v["sections"], "actions": dict(v["actions"]), "wef": sorted(v["wef"])}
                      for k, v in sorted(trail.items(), key=lambda kv: min(kv[1]["wef"] or {"9999"}))}
        chs = []
        for c in chapters:
            cn = roman_chapter(c.get("chapterNo"))
            chs.append({"num": cn, "title": c.get("chapterName"), "sections": [x["num"] for x in sections if x["chapter"] == cn]})
        out[aid] = {"id": aid, "act": a.get("actName"), "short": short, "act_no": None, "cbic_id": a["id"],
                    "enacted": rec["enacted"], "source": BASE_URL + "content-page/explore-act/" + str(a["id"]),
                    "chapters": chs, "sections": sections, "missing_text": missing, "amended_by": amended_by,
                    "versions": [{"version": h.get("versionNo"), "as_on": (h.get("amendmentDt") or "")[:10] or None,
                                  "pdf": h.get("pdfFilePath"), "html": h.get("htmlFilePath")} for h in hist]}
    return out, all_acts


BASE_URL = "https://taxinformation.cbic.gov.in/"


def parse_rules():
    lst = load_json("rules/rules.json") or []
    out = {}
    for r in lst:
        name = r.get("ruleDocName") or r.get("ruleName") or ""
        rid = parent = None
        for pat, i, act in RULES:
            if re.search(pat, name, re.I):
                rid, parent = i, act
                break
        if not rid:
            continue
        secs = load_json(f"rules/{r['id']}/sections.json") or []
        rules = []
        for s in secs:
            no = s.get("ruleNo") or s.get("sectionNo") or s.get("ruleSectionNo") or ""
            n = num_of(no) if re.match(r"^\s*Rule\b", no, re.I) else None
            if not n:
                continue
            f = SRC / f"rules/{r['id']}/sec/{s['id']}.html"
            nm = s.get("ruleName") or s.get("sectionName") or s.get("ruleSectionName") or ""
            if not f.exists():
                rules.append({"num": n, "heading": nm, "subs": [], "footnotes": [], "text": "", "missing_text": True,
                              "cbic_id": s["id"]})
                continue
            u = parse_unit(f.read_bytes(), "rule", n, nm)
            subs = [dict(x, path=x["path"]) for x in u["subs"]] or [{"path": "", "kind": "body", "label": "", "text": u["text"]}]
            rules.append({"num": n, "heading": nm or u["heading"], "subs": subs, "footnotes": u["footnotes"],
                          "text": u["text"], "source": MAN.get(f"rules/{r['id']}/sec/{s['id']}.html", {}).get("url"),
                          "cbic_id": s["id"]})
        # a rule number repeated (an old and a new version listed) keeps the first; the rest are recorded
        seen, dup = set(), []
        uniq = []
        for x in rules:
            if x["num"] in seen:
                dup.append(x["num"]); continue
            seen.add(x["num"]); uniq.append(x)
        out[rid] = {"id": rid, "title": name, "act": parent, "cbic_id": r["id"], "notified": (r.get("issueDt") or "")[:10] or None,
                    "rules": uniq, "duplicate_numbers": dup}
    return out


# ------------------------------------------------------------------ references in Rules and in notifications

KW = r"(?:sub-sections?|sub-clauses?|[Ss]ections?|clauses?|sub-rules?|[Rr]ules?)"
ITEM = r"(?:\(\w{1,5}\)|\d{1,3}[A-Z]{0,3}\b)"
LIST = rf"{ITEM}(?:\s*(?:\(both inclusive\))?\s*(?:,|and|or|to)\s*{ITEM})*"
PIECE = re.compile(rf"\b({KW})\s+({LIST})")
OF_PIECE = re.compile(rf"^\s*,?\s*(?:of|in)\s+(?:the\s+said\s+)?({KW})\s*({ITEM})")
NAMED = re.compile(r"^\s*,?\s*(?:of|under|in)\s+(?:the\s+)?((?:(?:[A-Z][\w()&'’-]*|(?<=Union )territory|\(No\.\s*\d+\)|\([A-Z][\w ]*\))\s+(?:(?:and|of|to|for|the)\s+)?){1,10}"
                   r"(?:Act|Rules)(?:,\s*\d{4})?(?:\s*\(\s*\d+\s+of\s+\d{4}\s*\))?|said\s+Act|said\s+[Rr]ules|Act|these\s+rules)")
LVL = {"section": 0, "rule": 0, "sub-section": 1, "sub-rule": 1, "clause": 2, "sub-clause": 3}


def kwlevel(kw):
    k = kw.lower().rstrip("s")
    return LVL[k], ("rule" if "rule" in k else "section" if "section" in k else None)


def expand(lst):
    toks = re.findall(rf"{ITEM}|\bto\b", re.sub(r"\(both inclusive\)", "", lst))
    out, i = [], 0
    while i < len(toks):
        t = toks[i]
        if t == "to" and out and i + 1 < len(toks):
            a, b = out[-1], toks[i + 1].strip("()")
            if a.isdigit() and b.isdigit() and int(b) - int(a) < 200:
                out.extend(str(k) for k in range(int(a) + 1, int(b) + 1))
            elif len(a) == 1 and len(b) == 1 and a.isalpha() and b.isalpha():
                out.extend(chr(k) for k in range(ord(a) + 1, ord(b) + 1))
            else:
                out.append(b)
            i += 2
            continue
        out.append(t.strip("()"))
        i += 1
    return out


def read_refs(text, default_section_doc, default_rule_doc, here_doc=None, here_num=None, here_path=""):
    """Read chains such as 'clause (a) of sub-rule (1) of rule 36', 'sub-section (2) of section 16 of the Act',
    'section 9 of the Integrated Goods and Services Tax Act, 2017'. Returns [{raw, doc, num, path, external}]."""
    out, pos, pieces = [], 0, []
    text = re.sub(r"\b([Ss])ub\s*-?\s*(sections?|rules?|clauses?)\b", lambda m: m.group(1).lower() + "ub-" + m.group(2), text)
    for m in PIECE.finditer(text):
        if m.start() < pos:
            continue
        if re.search(r"Part\s+[IVX]+\s*,\s*$", text[max(0, m.start() - 20):m.start()]):  # Gazette of India, Part II, Section 3: not a provision
            continue
        lvl, fam = kwlevel(m.group(1))
        items = expand(m.group(2))
        end = m.end()
        outer = {}
        ofam = fam
        while True:
            mo = OF_PIECE.match(text[end:])
            if not mo:
                break
            l2, f2 = kwlevel(mo.group(1))
            if l2 >= lvl and l2 in outer:
                break
            outer[l2] = mo.group(2).strip("()")
            if l2 == 0:
                ofam = f2
            end += mo.end()
        named = NAMED.match(text[end:])
        nm = None
        if named:
            nm = named.group(1).strip()
            end += named.end()
        pos = end
        pieces.append(dict(m=m, lvl=lvl, fam=fam, items=items, outer=outer, ofam=ofam, nm=nm, end=end,
                           start=m.start()))
    # Pass two (as in tools/refs.py): an Act named at the end of a list belongs to every piece of the list
    # ("sub-sections (1) and (3) of section 50, sub-section (12) of section 54 and section 56 of the CGST Act").
    for i in range(len(pieces) - 2, -1, -1):
        p_, q_ = pieces[i], pieces[i + 1]
        if p_["nm"] is None and q_["nm"] is not None and \
                re.fullmatch(r"[\s,]*(?:and|or)?\s*", text[p_["end"]:q_["start"]]):
            p_["nm"] = q_["nm"]
    for pc in pieces:
        m, lvl, fam, items, outer, ofam, nm, end = (pc[k] for k in ("m", "lvl", "fam", "items", "outer", "ofam", "nm", "end"))
        raw = text[m.start():end]
        # which document
        top_fam = ofam if 0 in outer or lvl == 0 else fam
        if lvl > 0 and 0 not in outer:
            top_fam = fam if fam in ("rule", "section") else top_fam
        ext = None
        if nm:
            k = act_key(nm)
            if nm.lower() in ("act", "said act"):
                doc = default_section_doc
            elif nm.lower() in ("these rules", "said rules"):
                doc = default_rule_doc
            elif k:
                doc = k
            else:
                doc, ext = None, re.sub(r"\s+", " ", nm)
        else:
            doc = default_rule_doc if top_fam == "rule" else default_section_doc
        for it in items:
            tgt = {0: None, 1: None, 2: None, 3: None}
            tgt[lvl] = it
            for l2, v in outer.items():
                if l2 < lvl:
                    tgt[l2] = v
            implicit = tgt[0] is None
            if implicit:
                if here_doc is None or (doc != here_doc and nm):
                    continue
                if fam == "section" and here_doc != default_section_doc:
                    continue    # a bare "sub-section (3)" in a rule: the Act's section named earlier, not this rule
                if doc != here_doc:
                    doc_i = here_doc
                else:
                    doc_i = doc
                tgt[0] = here_num
                d = doc_i
            else:
                d = doc
            if not re.fullmatch(r"\d+[A-Z]*", str(tgt[0] or "")):
                continue
            p = "".join(f"({tgt[k]})" for k in (1, 2, 3) if tgt[k])
            pv = re.search(r"(?:\b(first|second|third|fourth|fifth|sixth)\s+)?proviso\s+to\s+$", text[max(0, m.start() - 40):m.start()])
            if pv and p:
                k = ["first", "second", "third", "fourth", "fifth", "sixth"].index(pv.group(1)) + 1 if pv.group(1) else 1
                p += "/proviso" + (f"#{k}" if k > 1 else "")
            elif re.search(r"\bExplanation\s*(\d*)\s+to\s+$", text[max(0, m.start() - 30):m.start()]) and p:
                p += "/expl" + (re.search(r"Explanation\s*(\d*)\s+to\s+$", text[max(0, m.start() - 30):m.start()]).group(1) or "1")
            out.append({"raw": raw[:200], "doc": d, "num": str(tgt[0]), "path": p, "external": ext, "implicit": implicit})
    return out


res_since = [lambda doc, num, date: []]


def resolver(acts, rules):
    idx = {}
    for aid, a in acts.items():
        idx[aid] = {str(s["num"]): {re.sub(r"#\d+$", "", x["path"]) for x in s["subs"]} | {x["path"] for x in s["subs"]}
                    for s in a["sections"]}
    for rid, r in rules.items():
        idx[rid] = {str(s["num"]): {re.sub(r"#\d+$", "", x["path"]) for x in s["subs"]} | {x["path"] for x in s["subs"]}
                    for s in r["rules"]}

    foot = {}
    for aid, a in acts.items():
        for x in a["sections"]:
            foot[(aid, str(x["num"]))] = x.get("footnotes", [])
    for rid, r in rules.items():
        for x in r["rules"]:
            foot[(rid, str(x["num"]))] = x.get("footnotes", [])

    def since(doc, num, date):
        """Footnotes on the target unit recording a substitution/omission in force after `date`."""
        return [f"{f['action']} w.e.f. {f['wef']}" + (f" by {f['by']['instrument']}" if f.get("by") else "")
                for f in foot.get((doc, str(num)), [])
                if f.get("action") in ("Substituted", "Omitted", "Deleted") and f.get("wef") and date and f["wef"] > date]

    res_since[0] = since

    def res(doc, num, path, src_path=None):
        """(ok, path, how). ok None if the document is not modelled. src_path: the citing place, when the reference
        names no section/rule of its own (clause (b) cited from inside (3) -> (3)(b))."""
        if doc not in idx:
            return None, path, ""
        secs = idx[doc]
        if num not in secs:
            return False, path, "no such section/rule"
        ps = secs[num]
        if not path or path in ps:
            return True, path, ""
        if src_path is not None:
            units = re.findall(r"/\w+(?:#\d+)?|\(\w+\)", src_path)
            for k in range(len(units), 0, -1):
                cand = "".join(units[:k]) + path
                if cand in ps:
                    return True, cand, ""
        # clauses lettered under (1) of a definitions section, or under the only sub-section
        for pre in ("(1)",):
            if pre + path in ps:
                return True, pre + path, "under (1)"
        hits = [p for p in ps if p.endswith(path) and "/" not in p and p.count("(") == path.count("(") + 1]
        if len(hits) == 1:
            return True, hits[0], "under its only enclosing unit"
        # "(1)(ii)" read as "(1)(l)(ii)": closing items after a clause list, nested by the reader under the last clause
        units = re.findall(r"\(\w+\)", path)
        if len(units) >= 2:
            pat = re.escape("".join(units[:-1])) + r"\(\w+\)" + re.escape(units[-1])
            hits = [p for p in ps if re.fullmatch(pat, p)]
            if len(hits) == 1:
                return True, hits[0], "nested by the reader under the clause before it"
        return False, path, "no such sub-division"
    return res, idx


# ------------------------------------------------------------------ notifications

CATS = ["Central Tax (Rate)", "Central Tax", "Integrated Tax (Rate)", "Integrated Tax", "Union Territory Tax (Rate)",
        "Union Territory Tax", "Compensation Cess (Rate)", "Compensation Cess"]


def canon_cat(c):
    c = re.sub(r"\s+", " ", (c or "").replace("(", " (")).strip()
    c = re.sub(r"\(\s*", "(", c)
    c = re.sub(r"\s*\)", ")", c)
    lc = c.lower()
    rate = "(rate)" in lc
    for base in ("Central Tax", "Integrated Tax", "Union Territory Tax", "Compensation Cess"):
        if lc.startswith(base.lower().split()[0]):
            if base == "Union Territory Tax" and not lc.startswith("union"):
                continue
            return base + (" (Rate)" if rate else "")
    return c


NOTIF_REF = re.compile(r"(?:Notification|notification)s?\s*(?:of\s+the\s+Government\s+of\s+India[^.;]{0,160}?)?"
                       r"(?:No\.?|number|Nos\.?)\s*([^;]{0,400}?)\s*,?\s*dated", re.S)
NUM_IN = re.compile(r"(\d{1,3})\s*/\s*(\d{4})\s*[-–—]?\s*((?:Central|Integrated|Union\s*Territory|Compensation)\s*(?:Tax|Cess)?\s*"
                    r"(?:\(\s*Rate\s*\)|\s*Rate)?)", re.I)


def pdf_text(p):
    try:
        r = subprocess.run(["pdftotext", "-layout", "-q", str(p), "-"], capture_output=True, timeout=120)
        return r.stdout.decode("utf-8", "replace")
    except Exception:
        return ""


def norm_no(no, cat=None):
    m = NUM_IN.search(no or "")
    if m:
        return f"{int(m.group(1))}/{m.group(2)}-{canon_cat(m.group(3))}"
    m = re.search(r"(\d{1,3})\s*/\s*(\d{4})", no or "")
    if m and cat:
        return f"{int(m.group(1))}/{m.group(2)}-{canon_cat(cat)}"
    return (no or "").strip()


POWERS = re.compile(r"(?:exercise\s+of\s+the\s+powers?\s+conferred\s+(?:by|under)|powers?\s+conferred\s+by|"
                    r"in\s+pursuance\s+of|under\s+the\s+powers?\s+conferred\s+by)\s+(.{0,1400}?)"
                    r"(?:,\s*the\s+(?:Central\s+)?Government|,\s*the\s+(?:Commissioner|Board|Chief)|the\s+Central\s+Government\s+(?:hereby|on\s+the)|"
                    r"hereby|(?<!No)(?<!Nos)(?<!\bs)(?<!\bss)\.\s)", re.S | re.I)


def flat(t):
    t = t.replace("–", "-").replace("—", "-").replace(" ", " ")
    t = re.sub(r"-\s*\n\s*", "-", t)
    return re.sub(r"\s+", " ", t)


def first_english(t):
    """Bilingual PDFs carry Hindi first; keep from the first English heading on."""
    m = re.search(r"(?:Government\s+of\s+India|GOVERNMENT\s+OF\s+INDIA|MINISTRY\s+OF\s+FINANCE|Ministry\s+of\s+Finance)", t)
    return t[m.start():] if m else t


def parse_notifications(res):
    recs, seen = [], {}
    base = SRC / "notifications" / "list"
    if not base.exists():
        return []
    for f in sorted(base.glob("*/*.json")):
        for r in json.load(open(f)):
            if r["id"] in seen:
                continue
            seen[r["id"]] = True
            cat = canon_cat(r.get("notificationCategory"))
            no = norm_no(r.get("notificationNo"), cat)
            if not re.match(r"\d+/\d{4}-", no):
                no = f"{no or 'unnumbered'}#{r['id']}"     # corrigenda and the like: kept, keyed by the portal's id
            y = (r.get("notificationDt") or "")[:4]
            rel = None
            for ext in ("html", "pdf"):
                cands = list((SRC / "notifications").glob(f"*/*/{r['id']}.{ext}"))
                if cands:
                    rel = cands[0]; break
            text = ""
            if rel and rel.suffix == ".pdf":
                text = pdf_text(rel)
            elif rel:
                text = " ".join(html_paras(rel.read_bytes())[0])
            eng = flat(first_english(text))
            rec = {"id": no, "cbic_id": r["id"], "content_id": r.get("contentId"), "number": no.split("/")[0] if "/" in no else None,
                   "year": int(no.split("/")[1][:4]) if re.match(r"\d+/\d{4}", no) else None, "type": cat,
                   "date": (r.get("notificationDt") or "")[:10] or None, "subject": (r.get("notificationName") or "").strip(),
                   "file": str(rel.relative_to(SRC)) if rel else None,
                   "source": MAN.get(str(rel.relative_to(SRC)), {}).get("url") if rel else None,
                   "remarks": r.get("ntRemarks"), "text_chars": len(eng)}
            # empowering provisions
            emp = []
            mp = POWERS.search(eng)
            if mp:
                clause = mp.group(1)
                rec["powers_clause"] = clause[:600]
                default = {"Central Tax": "cgst", "Central Tax (Rate)": "cgst", "Integrated Tax": "igst",
                           "Integrated Tax (Rate)": "igst", "Union Territory Tax": "utgst", "Union Territory Tax (Rate)": "utgst",
                           "Compensation Cess": "gstcomp", "Compensation Cess (Rate)": "gstcomp"}.get(cat, "cgst")
                rdef = {"cgst": "cgstr", "igst": "igstr", "utgst": "utgstr", "gstcomp": "compr"}[default]
                for x in read_refs(clause, default, rdef):
                    ok, p, how = res(x["doc"], x["num"], x["path"]) if x["doc"] else (None, x["path"], "")
                    later = res_since[0](x["doc"], x["num"], rec["date"]) if ok is False else []
                    emp.append(dict(x, ok=ok, path=p, how=how, since_amended=later))
            rec["empowering"] = emp
            # notifications cited, amended, rescinded
            cites, amends, rescinds, supersedes = [], [], [], []
            for mm in NUM_IN.finditer(eng):
                n2 = f"{int(mm.group(1))}/{mm.group(2)}-{canon_cat(mm.group(3))}"
                if n2 == no:
                    continue
                ctx = eng[max(0, mm.start() - 260): mm.end() + 60].lower()
                if n2 not in cites:
                    cites.append(n2)
                pre = eng[max(0, mm.start() - 400): mm.start()].lower()
                if re.search(r"(?:amended|rescinded|superseded)\s+(?:by|vide)\s+(?:the\s+)?(?:notification\s+)?(?:of\s+the\s+government[^.]{0,160}?)?"
                             r"(?:no\.?\s*)?$", pre[-200:]):
                    continue    # "as last amended by notification No. ...": a citation of the chain, not an edit
                if re.search(r"rescind|in supersession", pre[-400:]):
                    (supersedes if "supersession" in pre[-400:] else rescinds).append(n2)
                elif re.search(r"amendments?\s+(?:shall\s+be\s+made\s+)?in\s+(?:the\s+)?notifications?[^;]{0,260}$|"
                               r"(?:amend|amendments?\s+in)\s+(?:the\s+)?notification\s+(?:no\.?\s*)?$|"
                               r"in\s+the\s+said\s+notification[^;]{0,40}$", pre[-320:]):
                    amends.append(n2)
            if rec["id"].startswith("Corrigendum"):
                rec["corrects"] = cites[:1]
            rec["cites"] = cites
            rec["amends"] = sorted(set(amends) - set(rescinds))
            rec["rescinds"] = sorted(set(rescinds))
            rec["supersedes"] = sorted(set(supersedes))
            rec["amends_rules"] = bool(re.search(r"(?:Central|Integrated|Union\s+Territory)\s+Goods\s+and\s+Services\s+Tax\s+"
                                                 r"(?:\(\s*\w+\s+Amendment\s*\)\s+)?Rules", rec["subject"] + " " + eng[:3000]))
            rec["text"] = eng[:20000]
            recs.append(rec)
    return recs


# ------------------------------------------------------------------ circulars, instructions, orders

def parse_dated(kind, res):
    out, seen = [], set()
    base = SRC / kind / "list"
    if not base.exists():
        return []
    noK = {"circulars": "circularNo", "instructions": "instructionNo", "orders": "orderNo"}[kind]
    nmK = {"circulars": "circularName", "instructions": "instructionName", "orders": "orderName"}[kind]
    dtK = {"circulars": "circularDt", "instructions": "instructionDt", "orders": "orderDt"}[kind]
    catK = {"circulars": "circularCategory", "instructions": "instructionCategory", "orders": "orderCategory"}[kind]
    for f in sorted(base.glob("*/*.json")):
        for r in json.load(open(f)):
            if r["id"] in seen:
                continue
            seen.add(r["id"])
            rel = None
            for ext in ("html", "pdf"):
                c = list((SRC / kind).glob(f"*/*/{r['id']}.{ext}"))
                if c:
                    rel = c[0]; break
            text = pdf_text(rel) if rel and rel.suffix == ".pdf" else (" ".join(html_paras(rel.read_bytes())[0]) if rel else "")
            eng = flat(first_english(text))
            cat = r.get(catK) or ""
            dsec = "igst" if "IGST" in cat else "utgst" if "UTGST" in cat else "gstcomp" if "Cess" in cat else "cgst"
            cited = []
            for x in read_refs(eng, dsec, {"cgst": "cgstr", "igst": "igstr", "utgst": "utgstr", "gstcomp": "compr"}[dsec]):
                ok, p, how = res(x["doc"], x["num"], x["path"]) if x["doc"] else (None, x["path"], "")
                cited.append(dict(x, ok=ok, path=p, how=how))
            out.append({"kind": kind[:-1], "number": (r.get(noK) or "").strip(), "cbic_id": r["id"], "category": cat,
                        "date": (r.get(dtK) or r.get("issueDt") or "")[:10] or None, "subject": (r.get(nmK) or "").strip(),
                        "file": str(rel.relative_to(SRC)) if rel else None,
                        "source": MAN.get(str(rel.relative_to(SRC)), {}).get("url") if rel else None,
                        "notifications_cited": sorted({f"{int(a)}/{b}-{canon_cat(c)}" for a, b, c in NUM_IN.findall(eng)}),
                        "provisions_cited": cited, "text": eng[:20000]})
    return out


# ------------------------------------------------------------------ rates (stretch): only reported if clean

def parse_rates(notifs):
    """Schedules I-VI of 1/2017-Central Tax (Rate) as originally issued: (schedule, rate, S. No., HSN column, description),
    each row tied to the notification and file it came from. Amendments are NOT applied. The parse is accepted only if
    every Schedule's serial numbers run 1, 2, 3 ... with none missing (inserted "1A"-style rows allowed)."""
    base = next((n for n in notifs if n["id"] == "1/2017-Central Tax (Rate)" and n.get("file")), None)
    if not base:
        return None
    lines = pdf_text(SRC / base["file"]).splitlines()
    rate_of = {"I": "2.5%", "II": "6%", "III": "9%", "IV": "14%", "V": "1.5%", "VI": "0.125%"}
    rows, sched, in_list, page = [], None, False, 1
    for line in lines:
        if "\f" in line:
            page += line.count("\f")
        ms = re.match(r"^\s*Schedule\s+([IV]+)\s*[-–—]\s*([\d.]+)\s*%", line)
        if ms:
            sched, in_list = ms.group(1), False
            continue
        if re.match(r"^\s*List\s+\d+\s*\[", line) or re.match(r"^\s{0,3}Explanation", line):
            in_list = True
            continue
        if not sched or in_list:
            continue
        mr = re.match(r"^\s{0,3}(\d{1,3}[A-Z]?)\.\s+(\S.*)$", line)
        hsn = desc = None
        if mr:
            rest = mr.group(2)
            parts = re.split(r"\s{2,}", rest, maxsplit=1)
            if len(parts) == 2:
                hsn, desc = parts
            else:
                mh = re.match(r"^((?:\d{1,4}(?:\s\d{2}){0,3}|or|,|\[other\s+than|\s)+?)\s+([A-Z].*)$", rest)
                if mh:
                    hsn, desc = mh.group(1), mh.group(2)
        if mr and hsn and re.match(r"^(?:\d{1,4}|Chapter|Any)", hsn, re.I):
            rows.append({"schedule": sched, "cgst_rate": rate_of[sched], "sno": mr.group(1),
                         "hsn": re.sub(r"\s+", " ", hsn).strip(), "description": desc.strip(),
                         "hsn_incomplete": "[" in hsn and "]" not in hsn, "hsn_multiline": False,
                         "source": base["id"], "file": base["file"], "source_url": base.get("source"), "page": page})
        elif rows and rows[-1]["schedule"] == sched and re.match(r"^\s{4,}\S", line) and not re.match(r"^\s{0,3}\d", line) and \
                not re.match(r"^\s*(?:\(\d\)|S\.|No\.|Heading|Sub-heading|Tariff|Chapter\s*/|\d+\s*$)", line):
            mc = re.match(r"^\s{4,14}((?:\d{2,4}(?:\s\d{2}){0,3}|or|,|\]|\s)+\]?)(?:\s{2,}(\S.*))?$", line)
            if mc and re.search(r"\d", mc.group(1)):
                rows[-1]["hsn"] += " " + mc.group(1).strip()     # the HSN column runs on
                rows[-1]["hsn_multiline"] = True                  # words of two columns interleave: read the PDF
                if mc.group(2):
                    rows[-1]["description"] += " " + mc.group(2).strip()
                rows[-1]["hsn_incomplete"] = "[" in rows[-1]["hsn"] and "]" not in rows[-1]["hsn"]
            else:
                rows[-1]["description"] += " " + line.strip()
    # check the numbering per Schedule
    check = {}
    for sc in rate_of:
        nums = [int(re.match(r"\d+", r["sno"]).group()) for r in rows if r["schedule"] == sc and r["sno"].isdigit()]
        expect = list(range(1, (max(nums) if nums else 0) + 1))
        check[sc] = {"rows": sum(1 for r in rows if r["schedule"] == sc), "last": max(nums) if nums else 0,
                     "missing": sorted(set(expect) - set(nums)), "repeated": sorted({n for n in nums if nums.count(n) > 1})}
    clean = all(not c["missing"] and not c["repeated"] and c["rows"] for c in check.values())
    return {"notification": base["id"], "date": base["date"], "amendments_applied": False, "numbering_check": check,
            "clean": clean, "rows": rows}


# ------------------------------------------------------------------ main

def main():
    GB.mkdir(parents=True, exist_ok=True)
    (GB / "acts").mkdir(exist_ok=True)
    acts, all_acts = parse_acts()
    rules = parse_rules()
    for aid, a in acts.items():
        json.dump({k: a[k] for k in ("id", "act", "act_no", "source", "chapters", "sections")},
                  open(GB / "acts" / f"{aid}.json", "w"), ensure_ascii=False, indent=1)
    # references in the Acts: tools/refs.py itself
    rp = subprocess.run([sys.executable, str(ROOT / "tools" / "refs.py"), str(GB / "acts"), str(GB / "refs-acts.json")],
                        capture_output=True, text=True)
    (GB / "refs-acts.log").write_text(rp.stdout + rp.stderr)
    act_refs = json.load(open(GB / "refs-acts.json")) if (GB / "refs-acts.json").exists() else []
    res, idx = resolver(acts, rules)
    # references in the Rules
    rule_refs = []
    for rid, R in rules.items():
        for s in R["rules"]:
            for x in s["subs"]:
                for r in read_refs(x["text"], R["act"], rid, rid, s["num"], x["path"]):
                    ok, p, how = res(r["doc"], r["num"], r["path"], x["path"] if r["implicit"] else None) \
                        if r["doc"] else (None, r["path"], "")
                    rule_refs.append({"src_doc": rid, "src": s["num"], "src_path": re.sub(r"#\d+$", "", x["path"]),
                                      "dst_doc": r["doc"], "dst": r["num"], "dst_path": p, "external": r["external"],
                                      "ok": ok, "how": how, "raw": r["raw"]})
    json.dump({"acts": acts, "rules": rules, "all_acts_on_portal": all_acts, "act_refs": act_refs, "rule_refs": rule_refs},
              open(BUILD / "gst-acts.json", "w"), ensure_ascii=False, indent=1)

    notifs = parse_notifications(res)
    ids = {n["id"] for n in notifs}
    for n in notifs:
        n["amends_unknown"] = [x for x in n["amends"] + n["rescinds"] + n["supersedes"] if x not in ids]
    # who amends / rescinds me
    back = defaultdict(lambda: {"amended_by": [], "rescinded_by": []})
    for n in notifs:
        for x in n["amends"]:
            back[x]["amended_by"].append(n["id"])
        for x in n["rescinds"] + n["supersedes"]:
            back[x]["rescinded_by"].append(n["id"])
    for n in notifs:
        n.update(back.get(n["id"], {"amended_by": [], "rescinded_by": []}))
    json.dump(notifs, open(BUILD / "gst-notifications.json", "w"), ensure_ascii=False, indent=1)

    circs = []
    for k in ("circulars", "instructions", "orders"):
        circs += parse_dated(k, res)
    json.dump(circs, open(BUILD / "gst-circulars.json", "w"), ensure_ascii=False, indent=1)

    rates = parse_rates(notifs)
    if rates and rates["rows"] and rates["clean"]:
        json.dump(rates, open(BUILD / "gst-rates.json", "w"), ensure_ascii=False, indent=1)

    # summary
    def rate(rs, key="ok"):
        tried = [r for r in rs if r[key] is not None]
        good = [r for r in tried if r[key]]
        return {"total": len(rs), "modelled_target": len(tried), "resolve": len(good),
                "rate": round(len(good) / len(tried), 4) if tried else None}
    ar = [r for r in act_refs if r["kind"] in ("internal", "cross")]
    emp = [e for n in notifs for e in n["empowering"]]
    cp = [e for c in circs for e in c["provisions_cited"]]
    summ = {
        "acts": {a: {"sections": len(A["sections"]), "missing_text": A["missing_text"],
                     "subdivisions": sum(len(s["subs"]) for s in A["sections"]),
                     "footnotes": sum(len(s["footnotes"]) for s in A["sections"])} for a, A in acts.items()},
        "rules": {r: {"rules": len(R["rules"]), "duplicates": R["duplicate_numbers"],
                      "missing_text": [x["num"] for x in R["rules"] if x.get("missing_text")]} for r, R in rules.items()},
        "act_refs": rate(ar), "rule_refs": rate(rule_refs), "notification_empowering": rate(emp),
        "notifications": {"total": len(notifs), "with_text": sum(1 for n in notifs if n["text_chars"] > 200),
                          "with_empowering": sum(1 for n in notifs if n["empowering"]),
                          "by_type_year": Counter(f"{n['type']}|{n['year']}" for n in notifs),
                          "amend_edges": sum(len(n["amends"]) for n in notifs),
                          "rescind_edges": sum(len(n["rescinds"]) + len(n["supersedes"]) for n in notifs),
                          "edges_to_unknown": sum(len(n["amends_unknown"]) for n in notifs)},
        "circulars": {"total": len(circs), "by_kind": Counter(c["kind"] for c in circs), "provisions": rate(cp)},
        "rates_rows": len(rates["rows"]) if rates else 0,
    }
    json.dump(summ, open(BUILD / "gst-summary.json", "w"), ensure_ascii=False, indent=1, default=dict)
    print(json.dumps({k: v for k, v in summ.items() if k != "notifications"}, indent=1, default=dict))
    print("notifications", {k: v for k, v in summ["notifications"].items() if k != "by_type_year"})


if __name__ == "__main__":
    main()
