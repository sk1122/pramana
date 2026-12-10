"""The findings site: what the Lean proofs found in India's law, as one static page (no server, no outside scripts).

    python3 tools/gen_site.py site/index.html

Every finding on the page comes from a build output whose facts are proved by the Lean kernel, or is marked as a
script flag that no person has checked yet. Each finding names the Lean module that proves it.
"""
import json, re, sys, os, glob, collections, datetime

out = sys.argv[1]
B = "build/"
J = lambda p: json.load(open(B + p))
TODAY = datetime.date(2026, 12, 10)

C = J("constitution.json")
CL = J("constitution-lean.json")
rules = J("constitution-rules.json")
bills = J("bills-summary.json")
sun = J("sunsets.json")
checks = J("act-checks-official.json")
faults = J("corpus-faults.json")
corpus = J("corpus-summary.json")
stale = J("stale/concordance.json")
ctext = J("constitution-text.json")
pdiff = J("print-diff.json") if os.path.exists(B + "print-diff.json") else None
inv = {ln.split("\t")[0]: ln.rstrip("\n").split("\t") for ln in open("data/constitution/invariants.tsv")
       if ln.strip() and not ln.startswith("#")}

# --- counts of what is proved -------------------------------------------------------------------------------------
thms = 0
for root, _, fs in os.walk("IndiaLaw"):
    for f in fs:
        if f.endswith(".lean"):
            thms += len(re.findall(r"^(?:theorem|example)\b", open(os.path.join(root, f)).read(), re.M))

rules_by_law = {"Constitution": sum(rules["count"].values())}
kinds = collections.Counter(rules["count"])
for k, nm in (("bns", "BNS"), ("bnss", "BNSS"), ("bsa", "BSA")):
    if os.path.exists(B + f"{k}-rules.json"):
        c = J(f"{k}-rules.json")["count"]
        kinds.update(c)
        rules_by_law[nm] = sum(c.values())
act_powers = collections.Counter()
act_rules = {}
for p in glob.glob(B + "act-rules/*.json"):
    d = json.load(open(p))
    kinds.update(d["count"])
    for a, n in d["powers_by_actor"]:
        act_powers[a] += n
    if d["rules"]:
        act_rules[d["rules"][0]["doc"]] = len(d["rules"])
ar = J("act-rules-summary.json")
rules_by_law["Other central Acts"] = ar["rules"]

# --- 1. Bills -------------------------------------------------------------------------------------------------------
BILLS = {
    "129": ("Simultaneous elections to the Lok Sabha and the State Assemblies", "Introduced in the Lok Sabha, 2024; with a Joint Committee"),
    "130": ("Removal of a Prime Minister, Chief Minister or Minister held in custody for thirty days", "Introduced in the Lok Sabha, 2025; with a Joint Committee"),
    "131": ("Readjustment of Lok Sabha and Assembly seats after the census", "Rejected in the Lok Sabha, 17 April 2026"),
    "132": ("Readjustment of Lok Sabha and Assembly seats after the census (second Bill)", "Passed by Parliament (Lok Sabha 1 Dec, Rajya Sabha 3 Dec 2026); awaiting ratification by half the States"),
}
billdata = [{"n": n, "title": BILLS[n][0], "status": BILLS[n][1], "arts": sm["articles"],
             "broken": [{"id": i, "says": s, "art": inv.get(i, ["", ""])[1]} for i, s in sm["broken"]]}
            for n, sm in sorted(bills.items())]

# the 132nd Bill's "increase of fifty per cent." against today's seats (IndiaLaw/Cases/HalfSeats.lean)
seats = [l.rstrip("\n").split("\t") for l in open("data/seats/rp-act-1950-schedules.tsv") if l.strip() and not l.startswith("#")]
half = {"ls": [n for h, k, n, s in seats if h == "ls" and int(s) % 2], "ls_n": sum(1 for r in seats if r[0] == "ls"),
        "la": [n for h, k, n, s in seats if h == "la" and int(s) % 2], "la_n": sum(1 for r in seats if r[0] == "la")}

# --- 2. Time limits ------------------------------------------------------------------------------------------------
def d8(x):
    return f"{str(x)[:4]}-{str(x)[4:6]}-{str(x)[6:]}" if x else None


sunsets = [{"art": s["article"], "links": [{"act": l["act"], "old": l["old"][-60:], "new": l["new"][-60:],
                                             "assent": d8(l["assent"]), "force": d8(l["force"])} for l in s["links"]]}
           for s in sun]

# --- 3. Never in force --------------------------------------------------------------------------------------------
pend = []
for sec in C["sections"]:
    for t in sec.get("notes", []):
        if "notified" not in t:
            continue
        m = re.search(r"\(([\w-]+(?: [\w-]+)*) Amendment\) Act, (\d{4})", t)
        undone = "This amendment was omitted" in t
        if not m or ("w.e.f." in t and not undone):
            continue        # the print also gives a commencement date: not shown as never in force
        pend.append({"art": sec["num"], "act": m.group(1), "year": int(m.group(2)), "note": t[:420], "undone": undone})

# --- 4. Old criminal codes ----------------------------------------------------------------------------------------
cits = [c for c in stale.get("citations", []) if not c.get("state_amendment")]
dead = []
for m in re.finditer(r'kind := "cites a provision with no successor: [^"]+", loc := \{ act := "([^"]+)", sec := (\d+) \}, '
                     r'words := "((?:[^"\\]|\\.)*)", reason := "((?:[^"\\]|\\.)*)"', open("IndiaLaw/Stale.lean").read()):
    dead.append({"act": m.group(1), "sec": m.group(2), "words": m.group(3).replace('\\"', '"'),
                 "reason": m.group(4).replace('\\"', '"')})
stale_d = {"n": len(cits), "acts": len({c["src_act"] for c in cits}),
           "dots": [{"y": c["year"], "c": c["code"], "a": c["src_act"], "s": c["src"], "r": c["raw"][:140]} for c in cits],
           "dead": dead}

# --- 5. Proved wrong references, references to deleted articles ---------------------------------------------------
titles = {}
for f in checks["fines"]:
    titles[f["act"]] = f["title"]
for x in checks["old_names"]:
    titles.setdefault(x["act"], x["title"])
for a, v in corpus["by_act"].items():
    titles.setdefault(a, v.get("title", a))
CODES = {"bns": "Bharatiya Nyaya Sanhita, 2023", "bnss": "Bharatiya Nagarik Suraksha Sanhita, 2023",
         "bsa": "Bharatiya Sakshya Adhiniyam, 2023"}


def title(a):
    t = titles.get(a) or titles.get("the-" + a) or CODES.get(a) or a.replace("-", " ").capitalize()
    return re.sub(r"^The ", "", t)


for d in dead:
    d["t"] = title(d["act"])
wrong = [{"a": title(f["act"]), "s": f"{f['sec']}{f['path']}", "w": f["words"], "r": f["reason"]}
         for f in faults if f["kind"] == "wrong level word"]
omitted_refs = [{"src": r["src"], "path": r["src_path"], "raw": r["raw"], "to": r["dst"]} for r in CL["omitted"]]

# --- 6. Old names, fines --------------------------------------------------------------------------------------------
CODEW = {"Indian Penal Code", "Code of Criminal Procedure", "Indian Evidence Act, 1872"}
oldn = [x for x in checks["old_names"] if x["was"] not in CODEW]       # the codes are Finding 4
oldc = collections.Counter(x["was"] for x in oldn)
old_acts = collections.defaultdict(set)
for x in oldn:
    old_acts[x["was"]].add(x["act"])
now = {x["was"]: x["now"] for x in oldn}
since = {x["was"]: x["since"][:4] for x in oldn}
old = [{"was": k, "n": v, "acts": len(old_acts[k]), "now": now[k], "since": since[k]} for k, v in oldc.most_common()]
fines = [{"r": f["rupees"], "y": f["year"], "t": re.sub(r"^The ", "", f["title"]), "s": f["section"],
          "c": f["context"][-240:]} for f in checks["fines"] if not f["per_day"] and f["rupees"] > 0 and f.get("bound") == "max"]

# --- 7. Script flags (not yet checked by a person) --------------------------------------------------------------
flags = collections.Counter(f["kind"] for f in faults)

# --- per-Act lookup -----------------------------------------------------------------------------------------------
look = collections.defaultdict(lambda: {"f": [], "fi": [], "o": collections.Counter(), "st": 0})
for f in faults:
    look[f["act"]]["f"].append([f["kind"], f"{f['sec']}{f['path']}", f["words"][:160], f["basis"]])
for f in checks["fines"]:
    look[f["act"]]["fi"].append([f["rupees"], f["section"], f["per_day"]])
for x in checks["old_names"]:
    look[x["act"]]["o"][x["was"]] += 1
for c in cits:
    look[c["src_act"]]["st"] += 1
for a in act_rules:
    look[a]
lookup = []
for a, v in look.items():
    lookup.append({"t": title(a), "f": v["f"][:60], "nf": len(v["f"]), "fi": v["fi"][:30], "o": dict(v["o"]),
                   "st": v["st"], "r": act_rules.get(a, act_rules.get("the-" + a, 0))})
lookup.sort(key=lambda x: -(x["nf"] + sum(x["o"].values()) + x["st"]))

# --- the 1949 replay --------------------------------------------------------------------------------------------
replay = None
if os.path.exists(B + "Replay1950.json") and os.path.exists(B + "history-back.json"):
    rp, hb = J("Replay1950.json"), J("history-back.json")
    c = hb["counts"]
    arts = [a for a in rp["articles"] if not re.match(r"S\d", a)]
    replay = {"proved": len(arts), "changed": sum(1 for a in arts if hb["articles"][a]["steps"]),
              "in_force": sum(1 for a in hb["articles"] if not re.match(r"S\d", a)),
              "sx": sum(1 for a in rp["articles"] if re.match(r"S(?:9|1\d)_", a)), "s56": sum(1 for a in rp["articles"] if re.match(r"S[56]_", a)), "s8": int("S8_1" in rp["articles"]),
              "sx_in_force": sum(v for k, v in hb["counts"].get("Schedules inserted whole", {}).items() if k.endswith("in force")),
              "s7": sum(1 for a in rp["articles"] if a.startswith("S7_")), "s7_in_force": sum(1 for a in hb["articles"] if a.startswith("S7_")) + sum(v for k, v in hb["counts"].get("Seventh Schedule entries", {}).items() if k not in ("exact to 1950", "inserted later")),
              "stops": c.get("history stops at an Act", 0), "differ": c.get("exact to 1950, differs from the 1949 print", 0),
              "noscan": c.get("exact to 1950, no scan to compare", 0),
              "fn": c.get("exact to 1950 by the print's footnotes", 0), "fn_ins": c.get("inserted later, by the print's footnotes", 0)}

con_powers = collections.Counter()
for r in rules["rules"]:
    if r["doc"] == "coi" and r["kind"] == "power" and r["actor"]:
        con_powers[r["actor"]] += 1

# --- the Constitution on any day ----------------------------------------------------------------------------------
onday = None
if os.path.exists(B + "Replay1950.json"):
    rp = J("Replay1950.json")
    vs = {a: v for a, v in rp.get("versions", {}).items() if len(v) > 1}
    def _ord(k):
        m = re.match(r"S7_(I{1,3})_(\d+)", k)
        if m:
            return (10000 + len(m.group(1)) * 1000 + int(m.group(2)), k)
        m = re.match(r"S(\d+)_(\d+)", k)
        if m:
            return (100000 * int(m.group(1)) + int(m.group(2)), k)
        return (int(re.match(r"\d+", k).group()), k)
    onday = {"versions": sorted(vs.items(), key=lambda x: _ord(x[0])),
             "unchanged": len(rp["articles"]) - len(vs), "from_scan": rp.get("from_scan", {})}

# --- what would point at nothing if an Act were repealed ----------------------------------------------------------
repeal = None
if os.path.exists(B + "mentions.json"):
    mn = J("mentions.json")
    docs, idx = [], {}
    def di(w, i, t):
        if (w, i) not in idx:
            idx[(w, i)] = len(docs)
            docs.append([w, re.sub(r"^The ", "", t or i)])
        return idx[(w, i)]
    acts_r = []
    for i, v in sorted(mn["acts"].items(), key=lambda x: x[1]["t"]):
        acts_r.append([i, re.sub(r"^The ", "", v["t"]), [[di(w, j, t), sec] for w, j, t, sec in v["by"]]])
    cid = {a[0]: n for n, a in enumerate(acts_r)}
    docrow = [-1] * len(docs)            # a central Act that names another: its own row, for the second step
    for (w, j), n in idx.items():
        if w == "central":
            docrow[n] = cid.get(j, -1)
    repeal = {"acts": acts_r, "docs": docs, "row": docrow, "counts": mn["counts"]}

# --- 10. Every amending Bill since 1952, against the Act it amends ------------------------------------------------
billchk = None
if os.path.exists(B + "bill-checks.json"):
    bc = J("bill-checks.json")
    rows = []
    for b in bc["bills"]:
        for i in b["instructions"]:
            if i["result"] == "old words missing":
                rows.append({"b": b["bill"], "y": b["year"], "h": b["house"], "no": b["number"], "st": b["status"],
                             "e": b["enacted"], "a": b["amends"], "s": i["sec"], "op": i["op"], "old": i["old"][:160],
                             "new": (i["new"] or "")[:160], "r": i["result"]})
    billchk = {"listed": bc.get("listed"), "files": bc.get("with_text"), "checked": len(bc["bills"]),
               "counts": dict(bc["counts"]), "rows": rows}

# --- 11. State and Union territory Acts --------------------------------------------------------------------------
states = None
if os.path.exists(B + "states-summary.json"):
    ss = J("states-summary.json")
    states = {"total": ss["total"], "by": sorted(([k.replace("-", " ").title(), v] for k, v in ss["states"].items()),
                                                 key=lambda x: -x[1]["acts"])}

data = {
    "as_on": C["as_on"], "today": str(TODAY), "theorems": thms, "rules_total": sum(rules_by_law.values()),
    "kinds": dict(kinds), "acts": checks["acts"],
    "refs_inside": CL["summary"]["refs_inside"]["ok"], "refs_ok": corpus["ok"] + CL["summary"]["refs_inside"]["ok"] + CL["summary"]["acts"]["ok"],
    "mutants": ctext["mutants_rejected"], "survivors": len(ctext["mutant_survivors"]), "quotes": ctext["quotes"],
    "bills": billdata, "inv_total": len(inv), "sunsets": sunsets, "pending": pend, "stale": stale_d,
    "wrong": wrong, "omitted_refs": omitted_refs, "old": old, "old_total": len(oldn),
    "old_acts": len({x["act"] for x in oldn}), "fines": fines,
    "flags": flags.most_common(), "lookup": lookup,
    "con_powers": con_powers.most_common(10), "act_powers": [p for p in act_powers.most_common(13) if p[0]][:12],
    "replay": replay, "billchk": billchk, "states": states, "onday": onday, "repeal": repeal, "half": half,
    "limits": J("limits1949.json") if os.path.exists(B + "limits1949.json") else None,
    "pmb": J("pmb.json") if os.path.exists(B + "pmb.json") else None,
    "editor": J("editor.json") if os.path.exists(B + "editor.json") else None,
    "powers": {k: v for k, v in J("powers.json").items() if k not in ("per_article_today", "days")} if os.path.exists(B + "powers.json") else None,
    "pmbc": ({k: v for k, v in J("pmb-const.json").items() if k != "bills"} | {"breaks": [{x: b[x] for x in ("bill", "house", "year", "no", "member", "status", "breaks", "touched")} for b in J("pmb-const.json")["bills"] if b.get("applied")]}) if os.path.exists(B + "pmb-const.json") else None,
}

page = open("tools/site_template.html").read()
os.makedirs(os.path.dirname(out) or ".", exist_ok=True)
open(out, "w").write(page.replace("__DATA__", json.dumps(data, ensure_ascii=False, separators=(",", ":"))))
print(out, os.path.getsize(out) // 1024, "KB;", thms, "theorems")
