"""Give each State Act's JSON its title from India Code's record (MANIFEST.tsv from tools/indiacode_states.py).

    python3 tools/state_titles.py <state>/MANIFEST.tsv build/states/<state>/json
"""
import csv, json, os, re, sys

man, jd = sys.argv[1:3]
rows = {r["slug"]: r for r in csv.DictReader(open(man, encoding="utf-8"), delimiter="\t")} if os.path.exists(man) else {}
for f in os.listdir(jd):
    if not f.endswith(".json"):
        continue
    r = rows.get(f[:-5])
    if not r:
        continue
    p = os.path.join(jd, f)
    a = json.load(open(p))
    t = re.sub(r"\s+", " ", r["title"]).strip()
    if r.get("year") and not re.search(r"\d{4}\s*$", t):
        t += f", {r['year']}"
    if a.get("act") != t:
        a["act"] = t
        a["act_no"] = r.get("act_no", "")
        json.dump(a, open(p, "w", encoding="utf-8"), ensure_ascii=False)
