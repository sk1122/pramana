"""Private Members' Bills since 1952, from sansad.in's lists of both Houses, and which of them became law.

    python3 tools/pmb_summary.py <bills dir>/bills.json build/corpus-official build/pmb.json

A reading of sansad.in's records, not a theorem. A Bill listed by both Houses is counted once (same name and same
introduced file). sansad.in's records are thin before 1990 (52 Private Members' Bills listed for the 1950s), so the
count of those that became law is a floor. Each one recorded as an Act is matched to the Act in India Code by number
and year where India Code still holds it.
"""
import collections, glob, json, os, re, sys

bills_p, corpus, out = sys.argv[1:4]
recs = json.load(open(bills_p))
seen, pmb = set(), []
for r in recs:
    if r.get("billType") != "Private Member":
        continue
    k = (re.sub(r"[^a-z0-9]+", " ", (r.get("billName") or "").lower()).strip(), r.get("billIntroducedFile") or r.get("billName"))
    if k in seen:
        continue
    seen.add(k)
    pmb.append(r)

acts = {}
for p in glob.glob(os.path.join(corpus, "*.json")):
    d = json.load(open(p))
    m = re.match(r"\s*(\d+)\s+of\s+(\d{4})", d.get("act_no") or "")
    if m:
        acts[(m.group(1), m.group(2))] = d.get("act") or d["id"]

law = []
for r in pmb:
    if r.get("status") == "Assented" or r.get("actNo"):
        y = (r.get("billAssentedDate") or "")[-4:]
        law.append({"bill": r["billName"], "house": r["_listedIn"], "year": r.get("billYear"), "act_no": r.get("actNo"),
                    "assent": r.get("billAssentedDate"), "in_force": acts.get((str(r.get("actNo")), y))})
const = [r for r in pmb if re.search(r"Constitution\b.*Amendment", r.get("billName") or "")]
res = {"total": len(pmb), "by_status": collections.Counter(r.get("status") or "not given" for r in pmb).most_common(),
       "by_decade": sorted(collections.Counter((r.get("billYear") or 0) // 10 * 10 for r in pmb).items()),
       "law": law, "passed_one_house": [r["billName"] for r in pmb if r.get("status") == "Passed" and not r.get("actNo")],
       "constitution": len(const), "constitution_law": sum(1 for r in const if r.get("status") == "Assented"),
       "constitution_by_status": collections.Counter(r.get("status") or "not given" for r in const).most_common()}
json.dump(res, open(out, "w"), ensure_ascii=False, indent=1)
print(f"{res['total']} Private Members' Bills; {len(law)} recorded as Acts; {res['constitution']} to amend the "
      f"Constitution, {res['constitution_law']} became law")
