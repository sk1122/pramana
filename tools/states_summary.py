"""Totals over every State's Acts: how many were read, their sections, and what the checks found.

    python3 tools/states_summary.py build/states build/states-summary.json
"""
import glob, json, os, sys, collections

root, out = sys.argv[1:3]
res = {}
for d in sorted(glob.glob(os.path.join(root, "*/"))):
    st = os.path.basename(d.rstrip("/"))
    acts = glob.glob(os.path.join(d, "corpus", "*.json"))
    secs = sum(len(json.load(open(p))["sections"]) for p in acts)
    stale = json.load(open(f"{root}/{st}-stale.json")) if os.path.exists(f"{root}/{st}-stale.json") else []
    chk = json.load(open(f"{root}/{st}-checks.json")) if os.path.exists(f"{root}/{st}-checks.json") else {}
    pdfs = len(glob.glob(os.path.join(d, "json", "*.json")))
    res[st] = {"acts": len(acts), "sections": secs, "no_sections": sum(1 for p in acts if not json.load(open(p))["sections"]),
               "old_code_citations": len(stale), "old_code_acts": len({c["src_act"] for c in stale}),
               "small_fines": len([f for f in chk.get("fines", []) if f.get("bound") == "max" and f["rupees"] <= 100 and not f["per_day"]]),
               "old_names": len(chk.get("old_names", [])), "read": pdfs}
tot = collections.Counter()
for v in res.values():
    tot.update(v)
json.dump({"states": res, "total": tot}, open(out, "w"), indent=1)
print(f"{len(res)} States/UTs: {tot['acts']} Acts, {tot['sections']} sections; {tot['old_code_citations']} citations of the "
      f"repealed codes in {tot['old_code_acts']} Acts; {tot['small_fines']} fines of at most ₹100; {tot['old_names']} old names")
