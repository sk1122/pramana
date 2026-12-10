"""Join every citation of a repealed code to its successor.

    python3 tools/concordance.py build/stale/citations.json build/stale/candidates.json data/concordance build/old \
        build/acts build/stale/concordance.json

Successor of a cited section: a row of data/concordance/checked.tsv (read by hand), else the text-match proposal when
it is clear (top score >= 0.6, at least 0.2 ahead of the best other section), else none yet ("unmatched").
Outcome of each cited unit:
  live        the successor exists (the Lean build proves it exists in the new code)
  dead        no successor: the provision was dropped (none) or repealed before 2024 (repealed)
  unmatched   no checked row and no clear proposal
  act         the whole code is cited: General Clauses Act s.8 reads it as the new code
  old1898     a section of the Code of Criminal Procedure, 1898: needs the 1898 -> 1973 table, not built
  unknown     the cited section is not in the parsed old code
"""
import csv, json, sys
from collections import Counter
from pathlib import Path

CITES, CANDS, DATA, OLD, ACTS, OUT = map(Path, sys.argv[1:7])
SUCC = {"ipc": "bns", "crpc": "bnss", "iea": "bsa"}
GAP, MIN = 0.2, 0.6


def tsv(p):
    rows = [l for l in open(p, encoding="utf-8") if not l.startswith("#")]
    return list(csv.DictReader(rows, delimiter="\t"))


oldsecs = {a: {s["num"]: s for s in json.load(open(OLD / f"{a}.json", encoding="utf-8"))["sections"]} for a in SUCC}
newch = {a: {c["num"] for c in json.load(open(ACTS / f"{a}.json", encoding="utf-8"))["chapters"]} for a in SUCC.values()}
checked = {(r["code"], r["old"]): r for r in tsv(DATA / "checked.tsv")}
chapters = {(r["code"], r["old"]): r for r in tsv(DATA / "chapters.tsv")}
cands = json.load(open(CANDS, encoding="utf-8"))

conc = {}                                       # (code, "sec" or "sec(path)") -> row used by the proofs
for (code, old), r in checked.items():
    conc[(code, old)] = {"code": code, "old": old, "new_act": None if r["new_act"] == "-" else r["new_act"],
                         "new_sec": None if r["new_sec"] == "-" else int(r["new_sec"]), "new_path": r["new_path"],
                         "relation": r["relation"], "partial": r["partial"], "basis": "reading", "note": r["note"]}
for key, v in cands.items():
    code, old = key.split(":")
    if (code, old) in conc or not v["cands"]:
        continue
    t = v["cands"][0]
    other = next((x for x in v["cands"][1:] if x["sec"] != t["sec"]), None)
    if t["score"] >= MIN and t["score"] - (other["score"] if other else 0) >= GAP:
        conc[(code, old)] = {"code": code, "old": old, "new_act": t["act"], "new_sec": int(t["sec"]),
                             "new_path": t["path"] if "/" not in t["path"] else "", "relation": "same",
                             "partial": "", "basis": f"text-match {t['score']}", "note": ""}

outcomes = []
for c in json.load(open(CITES, encoding="utf-8")):
    units = []
    if c["code"] == "crpc1898":
        units = [{"unit": s["sec"] + s["path"], "outcome": "old1898"} for s in c["secs"]] or \
                [{"unit": "", "outcome": "old1898" if c["chapters"] else "act"}]
    elif c["level"] == "act":
        units = [{"unit": "", "outcome": "act"}]
    else:
        for s in c["secs"]:
            u = s["sec"] + s["path"]
            row = conc.get((c["code"], u)) or conc.get((c["code"], s["sec"]))
            if s["sec"] not in oldsecs[c["code"]]:
                units.append({"unit": u, "outcome": "unknown"})
            elif row is None:
                units.append({"unit": u, "outcome": "unmatched"})
            elif row["new_act"] is None:
                units.append({"unit": u, "outcome": "dead", "row": row})
            else:
                units.append({"unit": u, "outcome": "live", "row": row})
        for ch in c["chapters"]:
            r = chapters.get((c["code"], ch))
            if r is None:
                units.append({"unit": "Chapter " + ch, "outcome": "unmatched"})
            else:
                assert r["new_chapter"] in newch[r["new_act"]], r
                units.append({"unit": "Chapter " + ch, "outcome": "live", "chapter": r})
    outcomes.append({**c, "units": units})

OUT.parent.mkdir(parents=True, exist_ok=True)
json.dump({"concordance": sorted(conc.values(), key=lambda r: (r["code"], r["old"])),
           "chapters": list(chapters.values()), "citations": outcomes}, open(OUT, "w", encoding="utf-8"),
          ensure_ascii=False, indent=1)
cen = [o for o in outcomes if not o["state_amendment"]]
print(len(conc), "concordance rows (", sum(r["basis"] == "reading" for r in conc.values()), "read by hand );",
      len(cen), "citations in central text")
print(" outcomes:", dict(Counter(u["outcome"] for o in cen for u in o["units"])))
for o in cen:
    for u in o["units"]:
        if u["outcome"] in ("dead", "unmatched", "unknown"):
            print(f"  {u['outcome']:9} {o['src_act']} s.{o['src']}: {o['code']} {u['unit']}  | {o['raw'][:70]}")
