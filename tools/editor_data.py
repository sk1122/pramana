"""Data for the site's Bill editor: Lean's text of every article, the tests, and which articles need the States.

    python3 tools/editor_data.py data/constitution/invariants.tsv build/constitution.json build/editor.json \
        [build/constitution-refs.json build/corpus-official]

References (for #lint): every reference to an article, from the Constitution itself and from the central Acts in the
official corpus (tools/const_refs.py), grouped by the article cited and the first clause label of the path ("(3)" in
"clause (3)(a)"), with a short name of where it comes from. Lean (IndiaLaw.Charter.refs) and the page use the same list.

Ratification: the proviso to article 368(2) is read from today's text. Articles it names (a), the Chapters it names (b)
(their articles from the print's Part and Chapter of each article) and article 368 itself (e) are listed exactly; (c)
the Lists are in the Seventh Schedule, which the editor does not edit; (d) "the representation of States in Parliament"
is a question of meaning, so articles 80, 81 and 82 are flagged as possibly within it, not as certain.
"""
import glob, json, re, sys

inv_p, con_p, out = sys.argv[1:4]
refs_p, corpus = (sys.argv[4], sys.argv[5]) if len(sys.argv) > 5 else (None, None)
TXT = {}
for p in glob.glob("IndiaLaw/Constitution/Text/T*.lean"):
    for m in re.finditer(r'^def a(\S+) : T := txt!"((?:[^"\\]|\\.)*)"', open(p).read(), re.M):
        TXT[m.group(1)] = re.sub(r'\\(.)', r'\1', m.group(2))
tests = []
for ln in open(inv_p):
    if not ln.strip() or ln.startswith("#"):
        continue
    i, art, words, means = ln.rstrip("\n").split("\t")[:4]
    if art in TXT and words in TXT[art]:
        tests.append({"id": i, "art": art, "words": words, "means": means})
secs = json.load(open(con_p))["sections"]
pv = re.search(r"Provided that if such amendment seeks to make any change in—(.*?)the amendment shall also require",
               next(s for s in secs if s["num"] == "368")["text"], re.S).group(1)
pv = re.sub(r"\d*\[|\]|\d\*+", "", pv)
ratify = {}
a = re.search(r"\(a\)(.*?)\(b\)", pv, re.S).group(1)
for n in re.findall(r"article (\d+[A-Z]*)", a):
    ratify[n] = "art. 368(2), proviso (a): names this article"
b = re.search(r"\(b\)(.*?)\(c\)", pv, re.S).group(1)
for ch, part in re.findall(r"Chapter ([IVX]+) of Part ([IVX]+)", b):
    for s in secs:
        if s["part"] == part and s["chapter"] == ch and s["num"] in TXT:
            ratify[s["num"]] = f"art. 368(2), proviso (b): Chapter {ch} of Part {part}"
ratify["368"] = "art. 368(2), proviso (e): the provisions of this article"
maybe = {n: "art. 368(2), proviso (d), “the representation of States in Parliament”, may apply" for n in ("80", "81", "82")}
refs, heads = {}, {}
if refs_p:
    import os
    names = {}
    for r in json.load(open(refs_p)):
        if r["dst_doc"] != "coi" or r["dst"] not in TXT:
            continue
        lab = (re.match(r"\(\w+\)", r.get("dst_path") or "") or [""])[0]
        if r["src_doc"] == "coi":
            if r["src"] == r["dst"]:
                continue
            who = f"art. {r['src']}{r.get('src_path') or ''}"
        elif r["src_doc"].startswith("coi"):
            continue
        else:
            if r["src_doc"] not in names:
                f = os.path.join(corpus, r["src_doc"] + ".json")
                names[r["src_doc"]] = json.load(open(f))["act"] if os.path.exists(f) else r["src_doc"]
            who = f"{names[r['src_doc']]}, s. {r['src']}"
        refs.setdefault(r["dst"], {}).setdefault((lab, who), 0)
    refs = {a: [[lab, f"{who} → art. {a}{lab}"] for lab, who in sorted(k)] for a, k in refs.items()}
heads = {a: t[:t.index(". ") + 1] if ". " in t else t.split(" ")[0] for a, t in TXT.items()}
json.dump({"refs": refs, "heads": heads, "art": TXT, "tests": tests, "ratify": ratify, "maybe": maybe,
           "order": sorted(TXT, key=lambda x: (int(re.match(r"\d+", x).group()), x))}, open(out, "w"), ensure_ascii=False)
print(sum(len(v) for v in refs.values()), "references into", len(refs), "articles;", len(TXT), "articles;", len(tests), "tests;", len(ratify), "articles need the States")
