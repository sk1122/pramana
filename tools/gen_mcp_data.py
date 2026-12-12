"""Package the checked data for the Pramana MCP server (mcp/data/).

Every record carries where it came from and how far it is checked, so the server can say so in each answer:
  gazette        parsed from the Gazette of India print (BNS, BNSS, BSA)
  official       parsed from the Legislative Department's Constitution, with its history replayed
  india-code     parsed from India Code's text of the Act; references checked, meaning not modelled
  repealed-act   a repealed central Act: India Code's record of what repealed it; its text is not held
  gazette-enacted  parsed from the Gazette print as enacted; later amendments not yet applied
  cbic           parsed from CBIC's tax information portal (taxinformation.cbic.gov.in); references checked
  copy           parsed from lexifina/india-law's copy of India Code; not yet compared with India Code's own PDF
  state          a State or UT Act, sections as found in the State's published text; not checked by proof
  read           an old-to-new successor read by hand (data/concordance/checked.tsv)
  text-match     an old-to-new successor proposed by comparing texts; not read by hand

usage: python3 tools/gen_mcp_data.py [out_dir]
"""
import json
import os
import re
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
B = ROOT / "build"
OUT = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "mcp" / "data"
(OUT / "act").mkdir(parents=True, exist_ok=True)


def W(name, obj):
    p = OUT / name
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(json.dumps(obj, ensure_ascii=False, separators=(",", ":")))


def year_of(name):
    m = re.search(r"(1[6-9]\d\d|20\d\d)\s*$", name.strip().rstrip("."))
    return int(m.group(1)) if m else None


def plain(t):
    """Drop the print's footnote marks, e.g. "2[21A. ...]" or "1*[imprisonment for life]"."""
    return re.sub(r"\s+", " ", re.sub(r"(?<![\w(])\d{1,3}\*?\[|\]|(?<=\s)\d{1,3}\*(?=\s)", "", t)).strip()


def subs(sec):
    """Sub-sections, clauses and provisos with their paths, e.g. [["(5)(b)", "..."], ...]."""
    return [[u.get("path", ""), plain(u.get("text", ""))] for u in sec.get("subs", []) if u.get("text")]


def flat(sec):
    """Text of a section with its numbering: from the sub-units when the parser kept them, else the plain text."""
    su = subs(sec)
    if su:
        lead = plain(sec.get("lead", "") or "")
        body = " ".join(f"{p} {t}".strip() for p, t in su)
        return (lead + " " + body).strip() if lead and not body.startswith(lead[:40]) else body
    if sec.get("text"):
        return plain(sec["text"])
    parts = []
    for s in sec.get("subs", []):
        parts.append(f"{s.get('path', '')} {s.get('text', '')}".strip())
    return plain(" ".join(parts))


SHORT = {
    "bns": ["BNS", "Bharatiya Nyaya Sanhita", "Bharatiya Nyaya Sanhita, 2023"],
    "bnss": ["BNSS", "Bharatiya Nagarik Suraksha Sanhita", "Bharatiya Nagarik Suraksha Sanhita, 2023"],
    "bsa": ["BSA", "Bharatiya Sakshya Adhiniyam", "Bharatiya Sakshya Adhiniyam, 2023"],
    "ipc": ["IPC", "I.P.C.", "Indian Penal Code", "Indian Penal Code, 1860", "Penal Code"],
    "crpc": ["CrPC", "Cr.P.C.", "Code of Criminal Procedure", "Code of Criminal Procedure, 1973"],
    "iea": ["IEA", "Evidence Act", "Indian Evidence Act", "Indian Evidence Act, 1872"],
    "constitution": ["Constitution", "Constitution of India", "COI"],
    "central-goods-and-services-tax-act-2017": ["CGST Act", "CGST", "Central Goods and Services Tax Act"],
    "integrated-goods-and-services-tax-act-2017": ["IGST Act", "IGST", "Integrated Goods and Services Tax Act"],
    "union-territory-goods-and-services-tax-act-2017": ["UTGST Act", "UTGST"],
    "goods-and-services-tax-compensation-to-states-act-2017": ["GST Compensation Act", "Compensation Cess Act"],
    "income-tax-act-2025": ["Income-tax Act, 2025", "IT Act 2025", "Income Tax Act 2025"],
    "income-tax-act-1961": ["Income-tax Act, 1961", "IT Act 1961", "Income Tax Act 1961"],
    "code-of-civil-procedure-1908": ["CPC", "C.P.C.", "Code of Civil Procedure"],
    "negotiable-instruments-act-1881": ["NI Act", "N.I. Act"],
    "information-technology-act-2000": ["IT Act, 2000", "Information Technology Act"],
    "companies-act-2013": ["Companies Act"],
    "prevention-of-money-laundering-act-2002": ["PMLA"],
    "narcotic-drugs-and-psychotropic-substances-act-1985": ["NDPS Act", "NDPS"],
    "protection-of-children-from-sexual-offences-act-2012": ["POCSO Act", "POCSO"],
}

index, headings = [], []

STOP = {"the", "and", "shall", "with", "any", "such", "which", "who", "whoever", "may", "for", "that", "under", "this",
        "section", "sanhita", "code", "person"}

# --- the three codes, from the Gazette
for k in ("bns", "bnss", "bsa"):
    a = json.load(open(B / "acts" / f"{k}.json"))
    secs = [{"num": str(s["num"]), "heading": (s.get("heading") or "").rstrip("."), "chapter": s.get("chapter"),
             "text": flat(s), "omitted": False, "subs": subs(s)} for s in a["sections"]]
    W(f"act/{k}.json", {"id": k, "name": a["act"], "act_no": a.get("act_no", ""), "basis": "gazette",
                        "source": a.get("source", ""), "sections": secs})
    index.append({"id": k, "name": a["act"], "year": 2023, "basis": "gazette", "in_force": True,
                  "sections": len(secs), "aliases": SHORT.get(k, [])})
    headings += [[k, s["num"], s["heading"]] for s in secs]

# --- the repealed codes, kept so old citations can be read and mapped
for k in ("ipc", "crpc", "iea"):
    a = json.load(open(B / "old" / f"{k}.json"))
    secs = [{"num": str(s["num"]), "heading": (s.get("heading") or "").rstrip("."), "text": flat(s),
             "omitted": bool(s.get("omitted"))} for s in a["sections"]]
    W(f"act/{k}.json", {"id": k, "name": a["act"], "basis": "repealed", "source": a.get("source", ""),
                        "repealed_by": {"ipc": "bns", "crpc": "bnss", "iea": "bsa"}[k], "repealed_on": "2024-07-01",
                        "sections": secs})
    index.append({"id": k, "name": a["act"], "year": year_of(a["act"]), "basis": "repealed", "in_force": False,
                  "repealed_by": {"ipc": "bns", "crpc": "bnss", "iea": "bsa"}[k], "repealed_on": "2024-07-01",
                  "sections": len(secs), "aliases": SHORT.get(k, [])})

# --- every other central Act, from India Code
skip = {"bharatiya-nyaya-sanhita-2023", "bharatiya-nagarik-suraksha-sanhita-2023", "bharatiya-sakshya-adhiniyam-2023"}
for f in sorted(os.listdir(B / "corpus-official")):
    a = json.load(open(B / "corpus-official" / f))
    if a["id"] in skip:
        continue
    secs = [{"num": str(s["num"]), "heading": (s.get("heading") or "").rstrip("."), "chapter": s.get("chapter"),
             "text": flat(s), "omitted": bool(s.get("omitted")), "subs": subs(s)} for s in a["sections"]]
    W(f"act/{a['id']}.json", {"id": a["id"], "name": a["act"], "act_no": a.get("act_no", ""), "basis": "india-code",
                              "source": a.get("source", ""), "sections": secs})
    index.append({"id": a["id"], "name": a["act"], "year": year_of(a["act"]), "basis": "india-code", "in_force": True,
                  "sections": len(secs), "aliases": SHORT.get(a["id"], [])})
    headings += [[a["id"], s["num"], s["heading"]] for s in secs if s["heading"]]

# --- Acts parsed from their Gazette print as enacted, with later amendments not yet applied (Income-tax Act, 2025)
for f in sorted((B / "incometax").glob("*.json")) if (B / "incometax").exists() else []:
    a = json.load(open(f))
    secs = [{"num": str(s["num"]), "heading": (s.get("heading") or "").rstrip("."), "chapter": s.get("chapter"),
             "text": flat(s), "omitted": bool(s.get("omitted")), "subs": subs(s)} for s in a["sections"]]
    W(f"act/{a['id']}.json", {"id": a["id"], "name": a["act"], "act_no": a.get("act_no", ""), "basis": "gazette-enacted",
                              "source": a.get("source", ""), "sections": secs})
    index = [x for x in index if x["id"] != a["id"]]
    index.append({"id": a["id"], "name": a["act"], "year": year_of(a["act"]), "basis": "gazette-enacted", "in_force": True,
                  "sections": len(secs), "aliases": SHORT.get(a["id"], [])})

# --- Acts held only in lexifina/india-law's copy of India Code (e.g. the Income-tax Act, 2025)
have = {a["id"] for a in index}
for f in sorted(os.listdir(B / "corpus")):
    a = json.load(open(B / "corpus" / f))
    if a["id"] in have or a["id"] in skip or re.search(r"amend-?ment-act", a["id"]):
        continue
    secs = [{"num": str(s["num"]), "heading": (s.get("heading") or "").rstrip("."), "chapter": s.get("chapter"),
             "text": flat(s), "omitted": bool(s.get("omitted")), "subs": subs(s)} for s in a["sections"]]
    W(f"act/{a['id']}.json", {"id": a["id"], "name": a["act"], "act_no": a.get("act_no", ""), "basis": "copy",
                              "source": a.get("source", ""), "sections": secs})
    index.append({"id": a["id"], "name": a["act"], "year": year_of(a["act"]), "basis": "copy", "in_force": True,
                  "sections": len(secs), "aliases": SHORT.get(a["id"], [])})

# --- GST: Rules (as provisions), notifications, circulars and the rate schedule as first issued (CBIC tax portal)
GST_RULE_IDS = {"cgstr": "cgst-rules-2017", "igstr": "igst-rules-2017", "compr": "gst-compensation-cess-rules-2017"}
GST_DOC = {"cgst": "central-goods-and-services-tax-act-2017", "igst": "integrated-goods-and-services-tax-act-2017",
           "utgst": "union-territory-goods-and-services-tax-act-2017", "gstcomp": "goods-and-services-tax-compensation-to-states-act-2017",
           **GST_RULE_IDS}
SHORT.update({"cgst-rules-2017": ["CGST Rules", "CGST Rules, 2017", "Central Goods and Services Tax Rules"],
              "igst-rules-2017": ["IGST Rules", "IGST Rules, 2017"], "gst-compensation-cess-rules-2017": ["Compensation Cess Rules"]})
if (B / "gst-acts.json").exists():
    ga = json.load(open(B / "gst-acts.json"))
    for k, r in ga["rules"].items():
        rid = GST_RULE_IDS[k]
        secs = [{"num": str(x["num"]), "heading": re.sub(r"\s+", " ", x.get("heading") or "").rstrip("."),
                 "text": flat(x), "omitted": bool(x.get("omitted")), "subs": subs(x)} for x in r["rules"]]
        W(f"act/{rid}.json", {"id": rid, "name": r["title"], "basis": "cbic", "kind": "rules", "source": "taxinformation.cbic.gov.in",
                              "sections": secs})
        index.append({"id": rid, "name": r["title"], "year": year_of(r["title"]), "basis": "cbic", "in_force": True,
                      "kind": "rules", "sections": len(secs), "aliases": SHORT.get(rid, [])})

    def doc_ref(e):
        return {"raw": e.get("raw"), "act_id": GST_DOC.get(e.get("doc")), "provision": (e.get("num") or "") + (e.get("path") or ""),
                "resolves": bool(e.get("ok")), "since_amended": e.get("since_amended") or []}

    nidx = []
    for n in json.load(open(B / "gst-notifications.json")):
        slug = re.sub(r"[^A-Za-z0-9]+", "-", n["id"]).strip("-").lower()
        rec = {"id": n["id"], "number": n["number"], "year": n["year"], "type": n["type"], "date": n["date"],
               "subject": re.sub(r"\s+", " ", n.get("subject") or ""), "source": n.get("source"),
               "empowering": [doc_ref(e) for e in n.get("empowering", [])], "powers_clause": n.get("powers_clause"),
               "amends": n.get("amends", []), "rescinds": n.get("rescinds", []), "supersedes": n.get("supersedes", []),
               "amended_by": n.get("amended_by", []), "rescinded_by": n.get("rescinded_by", []),
               "amends_rules": bool(n.get("amends_rules")), "cites": n.get("cites", [])}
        W(f"gst/n/{slug}.json", {**rec, "text": n.get("text") or ""})
        nidx.append({k: rec[k] for k in ("id", "type", "date", "subject")} | {"slug": slug})
    W("gst/notifications.json", nidx)
    cidx = []
    for c in json.load(open(B / "gst-circulars.json")):
        slug = c["kind"] + "-" + re.sub(r"[^A-Za-z0-9]+", "-", f"{c['number']}-{c['cbic_id']}").strip("-").lower()
        rec = {"kind": c["kind"], "number": c["number"], "category": c.get("category"), "date": c.get("date"),
               "subject": re.sub(r"\s+", " ", c.get("subject") or ""), "source": c.get("source"),
               "notifications_cited": c.get("notifications_cited", []), "provisions_cited": [doc_ref(e) for e in c.get("provisions_cited", [])]}
        W(f"gst/c/{slug}.json", {**rec, "text": c.get("text") or ""})
        cidx.append({k: rec[k] for k in ("kind", "number", "category", "date", "subject")} | {"slug": slug})
    W("gst/circulars.json", cidx)
    # full-text index over notification and circular texts; ids "n<i>" / "c<i>" point into the two index lists
    gpost = {}
    docs = [("n", i, x["subject"], json.load(open(OUT / "gst" / "n" / f"{x['slug']}.json"))["text"]) for i, x in enumerate(nidx)] + \
           [("c", i, x["subject"], json.load(open(OUT / "gst" / "c" / f"{x['slug']}.json"))["text"]) for i, x in enumerate(cidx)]
    for k, i, subj, tx in docs:
        sw = set(re.findall(r"[a-z0-9]{3,}", subj.lower())) - STOP
        for w in set(re.findall(r"[a-z0-9]{3,}", (subj + " " + tx[:20000]).lower())) - STOP:
            gpost.setdefault(w, []).append(f"{k}{i}" + ("*" if w in sw else ""))
    gsh = {}
    for w, ids in gpost.items():
        if len(ids) <= 1200:
            gsh.setdefault(w[:2], {})[w] = ids
    for k, v in gsh.items():
        W(f"gst/search/{k}.json", v)
    gr = json.load(open(B / "gst-rates.json"))
    W("gst/rates-2017.json", {"notification": gr["notification"], "date": gr["date"], "amendments_applied": gr["amendments_applied"],
                              "rows": [{k: r[k] for k in ("schedule", "cgst_rate", "sno", "hsn", "description", "hsn_multiline")} for r in gr["rows"]]})

    rh = json.load(open(B / "gst-rate-history.json"))
    W("gst/rate-history.json", {"about": rh["about"], "bases": {k: {"date": v["date"], "in_force_from": v["in_force_from"], "rates": v["rates"]} for k, v in rh["bases"].items()},
        "never_in_force": rh["never_in_force"], "unapplied": rh["unapplied"],
        "rows": [{"base": r["base"], "schedule": r["schedule"], "sno": r["sno"], "versions": [{k: v[k] for k in ("from", "to", "schedule", "cgst_rate", "hsn", "description", "by", "clause")} for v in r["versions"]]} for r in rh["rows"]]})

    for f, out in (("gst-exemption-history", "gst/exemption-history.json"), ("gst-cess-history", "gst/cess-history.json")):
        h = json.load(open(B / f"{f}.json"))
        W(out, {"about": h["about"], "end_of_cess": h.get("end_of_cess"), "unapplied_count": len(h["unapplied"]),
                "rows": [{"base": r.get("base"), "sno": r["sno"], "versions": [{k: v.get(k) for k in ("from", "to", "hsn", "description", "condition", "rate", "by", "clause")} for v in r["versions"]]} for r in h["rows"]]})

# --- repealed central Acts: an index only (name, number, what repealed it), from India Code's own file names
SMALL = {"of", "and", "the", "for", "to", "in", "on", "by", "or", "a", "an"}
RX = re.compile(r"^(?P<title>.+?)-(?P<no>\d+[a-z]?)-of-(?P<year>\d{4})-rep(?:-by)?-(?P<rest>.+)$")
RX2 = re.compile(r"^(?P<title>.+?-(?P<year>\d{4}))-rep(?:-by)?-(?P<rest>.+)$")  # no Act number in the file name


def human(slug):
    w = slug.split("-")
    if w and w[0] == "the":
        w = w[1:]
    t = " ".join(x if (i and x in SMALL) else x[:1].upper() + x[1:] for i, x in enumerate(w))
    return re.sub(r"\s+(\d{4})$", r", \1", t)


def by(rest):
    r = rest.replace("-", " ")
    r = re.sub(r"\bsec\b", "section", r)
    r = re.sub(r"\bsch\b", "Schedule", r)
    r = re.sub(r"\bact\b", "Act", r)
    for k, v in (("pun", "Punjab"), ("bom", "Bombay"), ("mad", "Madras"), ("ben", "Bengal"), ("u p", "U.P."), ("bur", "Burma"),
                 ("c p", "C.P."), ("b and o", "Bihar and Orissa")):
        r = re.sub(rf"^{k} Act\b", f"{v} Act", r)
    return r[:1].upper() + r[1:]


have = {a["id"] for a in index}
names = {norm_ for norm_ in (re.sub(r"[^a-z0-9]+", " ", a["name"].lower()).strip() for a in index)}
rep = []
for f in sorted({re.sub(r"\.(pdf|txt)$", "", x) for x in os.listdir(ROOT / "sources" / "indiacode" / "repealed")}):
    m = RX.match(f) or RX2.match(f)
    if not m:
        continue
    name = human(m.group("title"))
    if re.sub(r"[^a-z0-9]+", " ", name.lower()).strip() in names:
        continue  # an Act of the same name and year is held in force: keep that one
    rid = "repealed:" + f
    index.append({"id": rid, "name": name, "year": int(m.group("year")), "basis": "repealed-act", "in_force": False,
                  "act_no": f"{m.groupdict().get('no')} of {m.group('year')}" if m.groupdict().get("no") else "", "repealed_by": by(m.group("rest")),
                  "sections": 0, "aliases": []})
    rep.append(rid)

# --- the Constitution: today's text and, where replayed, its history
c = json.load(open(B / "constitution.json"))
h = json.load(open(B / "history-back.json"))["articles"]
arts = {}
for s in c["sections"]:
    n = str(s["num"])
    hb = h.get(n, {})
    arts[n] = {"heading": s.get("heading", ""), "part": s.get("part"), "omitted": bool(s.get("omitted")),
               "text": flat(s), "history": hb.get("steps", []), "history_back_to": hb.get("back_to"),
               "history_stops": hb.get("stopped"), "created": hb.get("created", False)}
    headings.append(["constitution", n, s.get("heading", "")])
# dated versions, as the site's "Constitution on any day" computes them (gen_site.py): [[yyyymmdd, text or None]]
_cd = (ROOT / "site" / "data-constitution.js").read_text()
_od = json.loads(_cd[_cd.index("=") + 1:].rstrip().rstrip(";")).get("onday") or {}
for n, vs in _od.get("versions", []):
    if n in arts:
        arts[n]["versions"] = vs
W("constitution.json", {"id": "constitution", "name": c["act"], "as_on": c["as_on"], "basis": "official",
                        "source": c["source"], "articles": arts,
                        "schedules": [{"num": x["num"], "name": x["name"]} for x in c["schedules"]]})
index.append({"id": "constitution", "name": c["act"], "year": 1950, "basis": "official", "in_force": True,
              "sections": len(arts), "as_on": c["as_on"], "aliases": SHORT["constitution"]})

# --- old code -> new code
conc = {"ipc": {}, "crpc": {}, "iea": {}}
for r in json.load(open(B / "stale" / "concordance.json"))["concordance"]:
    basis = "read" if not str(r.get("basis", "")).startswith("text-match") else "text-match"
    conc[r["code"]][str(r["old"])] = {"new_act": r["new_act"], "new_sec": str(r["new_sec"]), "path": r.get("new_path", ""),
                                      "relation": r["relation"], "partial": r.get("partial", ""), "basis": basis,
                                      "detail": r.get("basis", ""), "note": r.get("note", "")}





def toks(t):
    return set(re.findall(r"[a-z]{3,}", re.sub(r"\d+\*?\[|\]|\d+\*", "", t).lower())) - STOP


# Sections never cited in another Act have no proposal yet. Propose one by text: how much of the old section's words the
# new one holds (the new codes often join several old sections), with the headings' overlap. Checked on known pairs
# (IPC 302/103, 420/318, 376/64, 498A/85, 120B/61; CrPC 438/482, 154/173, 41/35, 167/187; Evidence Act 65B/63, 45/39).
new = {k: json.load(open(OUT / "act" / f"{k}.json"))["sections"] for k in ("bns", "bnss", "bsa")}
newt = {k: [(s["num"], toks(s["heading"]), toks(s["heading"] + " " + s["text"])) for s in v] for k, v in new.items()}
for old, nk in (("ipc", "bns"), ("crpc", "bnss"), ("iea", "bsa")):
    for s in json.load(open(OUT / "act" / f"{old}.json"))["sections"]:
        if s["num"] in conc[old] or s["omitted"]:
            continue
        h, t = toks(s["heading"]), toks(s["heading"] + " " + s["text"])
        if len(t) < 4:
            continue
        sc = sorted(((0.6 * len(t & nt) / len(t) + 0.4 * (len(h & nh) / len(h | nh) if h | nh else 0), n)
                     for n, nh, nt in newt[nk]), reverse=True)[:2]
        if sc and sc[0][0] >= 0.5 and (len(sc) < 2 or sc[0][0] - sc[1][0] >= 0.15):
            conc[old][s["num"]] = {"new_act": nk, "new_sec": sc[0][1], "path": "", "relation": "proposed", "partial": "",
                                   "basis": "text-match", "detail": f"text-match {sc[0][0]:.2f}", "note": ""}
W("concordance.json", conc)

# --- BNSS First Schedule: how each BNS offence is classified
s1 = json.load(open(B / "bnss-schedule1.json"))
W("schedule1.json", {"source": s1.get("source"), "basis": "gazette", "part1": s1["part1"], "part2": s1["part2"]})


# --- State and Union territory Acts (build/states/<state>/json): sections as found in the State's published text.
STATE_BASIS_NOTE = "state"
for st in sorted(d.name for d in (B / "states").iterdir() if (d / "json").is_dir()) if (B / "states").exists() else []:
    stname = " ".join(w if w in ("and", "of") else w.capitalize() for w in st.split("-"))
    for f in sorted((B / "states" / st / "json").glob("*.json")):
        a = json.load(open(f))
        if not a.get("sections"):
            continue
        aid = f"state-{st}--{a['id']}"
        nm = re.sub(r"\s+", " ", a["act"]).strip()
        if " " not in nm and "-" in nm:  # a file name, e.g. The-Court-Fees-Bihar-Amendment-Act-2008
            nm = re.sub(r"\s(\d{4})$", r", \1", nm.replace("-", " "))
            nm = re.sub(r"\bAmendment Act\b", "(Amendment) Act", nm)
        def _w(w):
            core = re.sub(r"[^A-Za-z]", "", w)
            if core.isupper() and 1 < len(core) <= 4 and core not in ("ACT", "AND", "THE", "FOR", "OF", "IN", "ON", "TO"):
                return w
            return re.sub(r"[A-Za-z]+", lambda m: m.group(0).capitalize(), w)
        nm = " ".join(_w(w) for w in nm.split())
        nm = re.sub(r"(?<!^)\b(And|Of|The|For|In|On|To)\b", lambda m: m.group(1).lower(), nm)
        nm = re.sub(r"\b(\d{4})\.?,\s*\1$", r"\1", nm).rstrip(".")
        nm = re.sub(r"^The ", "The ", nm)
        secs = [{"num": str(x["num"]), "heading": (x.get("heading") or "").rstrip("."), "text": plain(x.get("text") or ""),
                 "omitted": False, "subs": []} for x in a["sections"]]
        W(f"act/{aid}.json", {"id": aid, "name": nm, "act_no": a.get("act_no", ""), "basis": "state", "state": stname,
                              "source": "the State's published text, via India Code", "sections": secs})
        index.append({"id": aid, "name": nm, "year": year_of(nm), "basis": "state", "in_force": True, "sections": len(secs),
                      "aliases": [], "state": stname})

# --- cross-references inside and between Acts (build/corpus-refs.json, each checked against the Act it points to)
_names = {}
for a in index:
    if a["basis"] in ("state", "repealed-act"):
        continue
    for nmx in [a["name"]] + a.get("aliases", []):
        _names[re.sub(r"[^a-z0-9]+", " ", nmx.lower().replace("the ", " ")).strip()] = a["id"]
def _ext(nmx):
    return _names.get(re.sub(r"[^a-z0-9]+", " ", (nmx or "").lower().replace("the ", " ")).strip())
REFS = {}
if (B / "corpus-refs.json").exists():
    for r in json.load(open(B / "corpus-refs.json")):
        if r["kind"] in ("self", "chapter"):
            continue
        to_act = r["dst_act"] or (_ext(r["external"]) if r["kind"] == "external" else None)
        o = {"from_path": r["src_path"], "raw": r["raw"][:200], "kind": r["kind"], "to_act": to_act, "to_section": str(r["dst"]) if r["dst"] is not None else None,
             "to_path": r["dst_path"] or "", "ok": r["ok"]}
        if r["kind"] == "external" and not to_act:
            o["to_act_name"] = r["external"]
        REFS.setdefault(r["src_act"], {"out": {}, "in": {}})["out"].setdefault(str(r["src"]), []).append(o)
        if to_act and r["dst"] is not None:
            REFS.setdefault(to_act, {"out": {}, "in": {}})["in"].setdefault(str(r["dst"]), []).append(
                {"from_act": r["src_act"], "from_section": str(r["src"]), "from_path": r["src_path"], "to_path": r["dst_path"] or "", "raw": r["raw"][:200]})
    for k, v in REFS.items():
        W(f"refs/{k}.json", v)

# --- Bills: amending Bills checked instruction by instruction against the Act they amend, and pending Constitution Bills
bills = {"amending": {}, "constitution": [], "about": "Amending Bills since 1952 whose text was read against today's India Code text "
         "(tools/bill_check.py), and Constitution Amendment Bills applied word for word to the Constitution. Not every Bill is here."}
if (B / "bill-checks.json").exists():
    bc = json.load(open(B / "bill-checks.json"))
    bills["listed"] = bc.get("listed")
    for b in bc["bills"]:
        if b.get("act_id"):
            bills["amending"].setdefault(b["act_id"], []).append({k: b.get(k) for k in ("bill", "year", "house", "number", "status", "enacted", "act_no")} |
                {"instructions": [{x: i.get(x) for x in ("sec", "op", "old", "new", "result")} for i in b.get("instructions", [])]})
_bj = ROOT / "site" / "data-bills.js"
if _bj.exists():
    _d = json.loads(_bj.read_text().split("=", 1)[1].rstrip().rstrip(";"))
    bills["constitution"] = [{k: b.get(k) for k in ("n", "title", "status", "arts", "broken")} for b in _d.get("bills", [])]
W("bills.json", bills)

# --- full-text index, sharded by the first two letters of a word so the server loads only what a query needs.
# Postings point into headings.json (one entry per section), so every section with text is listed there.
headings = []
for a in index:
    if a["id"] == "constitution":
        for n, x in arts.items():
            headings.append(["constitution", n, x["heading"], x["text"]])
        continue
    if a["basis"] == "repealed-act":
        continue
    for x in json.load(open(OUT / "act" / f"{a['id']}.json"))["sections"]:
        headings.append([a["id"], x["num"], x["heading"], x["text"]])
post = {}
for i, (_, _, hd, tx) in enumerate(headings):
    for w in set(re.findall(r"[a-z]{3,}", (hd + " " + hd + " " + tx).lower())) - STOP:
        post.setdefault(w, []).append(i)
shards = {}
for w, ids in post.items():
    if len(ids) <= 6000:
        shards.setdefault(w[:2], {})[w] = ids
for k, v in shards.items():
    W(f"search/{k}.json", v)
headings = [h[:3] for h in headings]
W("index.json", index)
W("headings.json", headings)
meta = {"acts": len(index), "sections": sum(a["sections"] for a in index), "constitution_as_on": c["as_on"],
        "basis": Counter(a["basis"] for a in index), "concordance": {k: len(v) for k, v in conc.items()},
        "concordance_read": {k: sum(1 for x in v.values() if x["basis"] == "read") for k, v in conc.items()}}
W("meta.json", meta)
print(json.dumps(meta))
