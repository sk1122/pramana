"""Guard on the section reader: every Act's sections, as read, against the Act's own Arrangement of Sections.

    python3 tools/check_parse.py build/indiacode [build/parse-check.json]

A section the Arrangement lists but the reading lacks is "missing"; a section read that the Arrangement does not list
is "extra" (often a footnote or a Schedule row read as a section). Acts without an Arrangement are counted apart.
Exits non-zero if the share of listed sections that were read falls below FLOOR, so a parser change that loses
sections fails the build.
"""
import glob, json, os, sys

FLOOR = 0.98
src = sys.argv[1]
out = sys.argv[2] if len(sys.argv) > 2 else None
listed = read = missing = extra = no_arr = 0
worst = []
for p in sorted(glob.glob(os.path.join(src, "*.json"))):
    d = json.load(open(p))
    nums = {s["num"] for s in d["sections"]}
    lst = set(d.get("listed") or [])
    if not lst:
        no_arr += 1
        continue
    miss, ext = sorted(lst - nums), sorted(nums - lst)
    listed += len(lst); read += len(lst & nums); missing += len(miss); extra += len(ext)
    if miss or ext:
        worst.append({"act": d["id"], "missing": miss, "extra": ext})
worst.sort(key=lambda w: -(len(w["missing"]) + len(w["extra"])))
share = read / listed if listed else 1
print(f"sections listed in Arrangements: {listed}; read: {read} ({share:.1%}); missing {missing}, extra {extra}; "
      f"{no_arr} Acts without an Arrangement")
for w in worst[:8]:
    print("  ", w["act"][:60], "missing", w["missing"][:6], "extra", w["extra"][:6])
if out:
    json.dump({"listed": listed, "read": read, "missing": missing, "extra": extra, "acts": worst}, open(out, "w"), indent=1)
sys.exit(0 if share >= FLOOR else 1)
