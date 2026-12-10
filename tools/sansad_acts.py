"""Central Acts that India Code does not hold, taken from sansad.in's text of the Bill as passed by both Houses.

    python3 tools/sansad_acts.py <bills dir> sources/indiacode/MANIFEST.tsv build/sansad-acts.json

A Government Bill that sansad.in records as assented, with an Act number and year, is matched to India Code by
(number, year), against both its in-force and its repealed lists. A principal Act (not an amending, repealing,
Appropriation or Finance Bill, nor a Bill amending the Constitution) with no match is listed with the file to read: the
Bill as passed by both Houses, whose words are the words assented to (falling back to the Bill as passed by the House
that passed it second is not done: only the passed-both text is used). The list says which Acts lack a text too.

The texts are then read by tools/indiacode_one.sh like any India Code PDF (tools/build.sh), as "sansad-<slug>".
"""
import json, os, re, sys

bdir, man_p, out = sys.argv[1:4]
recs = json.load(open(os.path.join(bdir, "bills.json")))
have = set()
for ln in open(man_p):
    f = ln.rstrip("\n").split("\t")
    m = re.match(r"\s*(\d+)\s+of\s+(\d{4})", f[2] if len(f) > 2 else "")
    if m:
        have.add((int(m.group(1)), int(m.group(2))))
files = {}
for ln in open(os.path.join(bdir, "MANIFEST.tsv")):
    f = ln.rstrip("\n").split("\t")
    if len(f) >= 2 and f[0].startswith("http"):
        files[f[0]] = os.path.join(bdir, f[1].split("out/", 1)[-1])
SKIP = re.compile(r"Amend|Amdt|\bAmending\b|Repeal|Appro\w*ri|^\s*(?:The\s+)?Financ|Constitution|Validation|"
                  r"Removal of Difficulties|\bVote on Account\b|Special Provisions|Abolition|Extension to", re.I)


def words(t):
    t = re.sub(r"\b(the|act|bill|of|and|for|in|to|on|no)\b|\d+|[^a-z ]", " ", t.lower())
    return " ".join(t.split())


titles = set()
for ln in open(man_p):
    f = ln.rstrip("\n").split("\t")
    if len(f) > 1:
        y = re.search(r"\b(1[89]\d\d|20\d\d)\b", f[1])
        titles.add((words(re.sub(r",?\s*\d+ of \d{4}.*$", "", f[1])), y.group(1) if y else ""))
rows, seen = [], set()
for r in recs:
    if r.get("billType") != "Government" or r.get("status") != "Assented" or not r.get("actNo"):
        continue
    try:
        k = (int(r["actNo"]), int(r.get("actYear") or (r.get("billAssentedDate") or "")[-4:]))
    except ValueError:
        continue
    if k in have or k in seen:
        continue
    seen.add(k)
    name = re.sub(r"\s+", " ", r.get("billName") or "").strip()
    y = re.search(r"\b(1[89]\d\d|20\d\d)\b", name)
    principal = not SKIP.search(name) and (words(name), y.group(1) if y else "") not in titles
    pdf = files.get(r.get("billPassedInBothHousesFile") or "")
    title = re.sub(r"\bBILL\b|\bBill\b", "Act", name.title() if name.isupper() else name)
    slug = "sansad-" + re.sub(r"[^a-z0-9]+", "-", title.lower()).strip("-")
    rows.append({"act_no": f"{k[0]} of {k[1]}", "title": title, "principal": principal, "slug": slug,
                 "pdf": pdf if pdf and os.path.exists(pdf) else None, "house": r["_listedIn"], "bill_no": r.get("billNumber")})
json.dump(rows, open(out, "w"), ensure_ascii=False, indent=1)
p = [r for r in rows if r["principal"]]
print(f"{len(rows)} assented Government Bills whose Act India Code lacks; {len(p)} principal Acts, "
      f"{sum(1 for r in p if r['pdf'])} with the passed text downloaded")
