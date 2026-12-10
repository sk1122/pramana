"""Suggest the successor of each cited section of a repealed code by comparing texts.

    python3 tools/concord.py build/old build/acts build/stale/citations.json build/stale/candidates.json

For every old section that some Act cites, rank the units (sections and their subdivisions) of the code that
replaced it by TF-IDF cosine similarity of word unigrams and bigrams. This only proposes; the concordance that the
proofs use is data/concordance/*.tsv, where each row is checked by reading both texts.
"""
import json, math, re, sys
from collections import Counter
from pathlib import Path

OLD, ACTS, CITES, OUT = map(Path, sys.argv[1:5])
SUCC = {"ipc": "bns", "crpc": "bnss", "iea": "bsa"}
STOP = set("the of and or to a in any by be such shall is as for which with under on that this from it person".split())


def toks(t):
    w = [x for x in re.findall(r"[a-z]+", t.lower()) if x not in STOP and len(x) > 2]
    return w + [a + "_" + b for a, b in zip(w, w[1:])]


def units(act):
    d = json.load(open(ACTS / f"{act}.json", encoding="utf-8"))
    for s in d["sections"]:
        yield s["num"], "", s["heading"] + " " + s["text"]
        for x in s["subs"]:
            if x["kind"] in ("subsection", "definition", "clause") and x["path"].count("(") == 1 + (x["kind"] == "clause"):
                yield s["num"], x["path"], x["text"]


cites = json.load(open(CITES, encoding="utf-8"))
wanted = {(c["code"], s["sec"]) for c in cites for s in c["secs"] if c["code"] in SUCC}
out = {}
for old, new in SUCC.items():
    osec = {s["num"]: s for s in json.load(open(OLD / f"{old}.json", encoding="utf-8"))["sections"]}
    U = [(n, p, Counter(toks(t)), t) for n, p, t in units(new)]
    df = Counter(w for *_, c, _t in U for w in c)
    N = len(U)
    idf = {w: math.log(N / df[w]) for w in df}

    def vec(c):
        v = {w: (1 + math.log(k)) * idf.get(w, math.log(N)) for w, k in c.items()}
        n = math.sqrt(sum(x * x for x in v.values())) or 1
        return {w: x / n for w, x in v.items()}

    UV = [(n, p, vec(c), t) for n, p, c, t in U]
    for code, num in sorted(w for w in wanted if w[0] == old):
        s = osec.get(num)
        if not s:
            out[f"{old}:{num}"] = {"old": num, "missing_in_old": True, "cands": []}
            continue
        q = vec(Counter(toks(s["heading"] + " " + s["text"])))
        sc = sorted(((sum(q.get(w, 0) * x for w, x in v.items()), n, p, t) for n, p, v, t in UV), reverse=True)[:4]
        out[f"{old}:{num}"] = {"old": num, "heading": s["heading"], "text": s["text"][:400],
                               "cands": [{"act": new, "sec": n, "path": p, "score": round(x, 3), "text": t[:300]}
                                         for x, n, p, t in sc]}
OUT.parent.mkdir(parents=True, exist_ok=True)
json.dump(out, open(OUT, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
strong = sum(1 for v in out.values() if v["cands"] and v["cands"][0]["score"] >= 0.5)
print(len(out), "cited old sections;", strong, "with a top match scoring >= 0.5")
