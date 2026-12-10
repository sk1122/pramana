"""Which Acts name which: every central Act on India Code, and every State and Union territory Act read so far,
searched for the names of the central Acts.

    python3 tools/mentions.py build/corpus-official build/states build/mentions.json

An Act "names" another when its text carries that Act's short title and year ("the Companies Act, 2013"), as India
Code prints it, allowing for case, quotes, "the" and spacing. Each mention keeps the section it is in. This is a
reading of the official text: a name in a proviso that is spent still counts, and an Act that applies another without
naming it does not.

The site uses this to answer "if this Act were repealed, what would point at nothing?": the Acts that name it, and
the Acts that name those.
"""
import collections, glob, json, os, re, sys

central_dir, states_dir, out = sys.argv[1:4]


def norm(t):
    t = t.replace("’", "'").replace("‘", "'").replace("“", '"').replace("”", '"')
    t = re.sub(r"^the\s+", "", t.strip(), flags=re.I)
    return re.sub(r"[^a-z0-9]+", " ", t.lower()).strip()


def load(path):
    d = json.load(open(path))
    title = d.get("act") or ""
    return d["id"], title, d.get("sections", [])


central = {}
by_name = {}
for p in glob.glob(os.path.join(central_dir, "*.json")):
    i, title, secs = load(p)
    central[i] = (title, secs)
    m = re.match(r"(.+?),?\s*(\d{4})\s*$", title)
    if m:
        by_name[(norm(m.group(1)), m.group(2))] = i

docs = [("central", i, t, s) for i, (t, s) in central.items()]
skipped_central = collections.Counter()
for st in sorted(os.listdir(states_dir)):
    d = os.path.join(states_dir, st, "corpus")
    if os.path.isdir(d):
        for p in glob.glob(os.path.join(d, "*.json")):
            i, title, secs = load(p)
            if not title and secs:
                m = re.search(r"may be called the (.+?, \d{4})", secs[0].get("text", ""))
                title = m.group(1) if m else i
            m = re.match(r"(.+?),?\s*(\d{4})\s*$", title or "")
            if m and (norm(m.group(1)), m.group(2)) in by_name:
                skipped_central[st] += 1          # a central Act listed in a UT's collection: counted once, as central
                continue
            docs.append((st, i, title, secs))


# one pattern of every central title ("code of civil procedure 1908"), longest first, searched in each section's text
# with the same normalisation
titles = sorted(((k[0] + " " + k[1], i) for k, i in by_name.items()), key=lambda x: -len(x[0]))
TITLE = re.compile(r"\b(" + "|".join(re.escape(t) for t, _ in titles) + r")\b")
which = dict(titles)

mentions = collections.defaultdict(list)   # target central id -> [[where, act id, title, section]]
named_by = collections.Counter()
for where, i, title, secs in docs:
    seen = {}
    for s in secs:
        t = re.sub(r"[^a-z0-9]+", " ", ((s.get("heading") or "") + " " + (s.get("text") or "")).replace("’", "'").lower())
        t = re.sub(r"\b(\d{4}) \d{1,3} of \1\b", r"\1", t)       # "1897 10 of 1897"
        for m in TITLE.finditer(t):
            tgt = which[m.group(1)]
            if tgt != i:
                seen.setdefault(tgt, str(s.get("num")))
    for tgt, sec in seen.items():
        mentions[tgt].append([where, i, title, sec])
        named_by[where] += 1

res = {"acts": {i: {"t": central[i][0], "by": sorted(mentions.get(i, []))} for i in central},
       "counts": {"central acts": len(central), "documents read": len(docs),
                  "states": sorted({d[0] for d in docs if d[0] != "central"}), "links": dict(named_by),
                  "central acts in state collections": dict(skipped_central)}}
json.dump(res, open(out, "w"), ensure_ascii=False)
top = sorted(res["acts"].items(), key=lambda x: -len(x[1]["by"]))[:10]
print(f"{len(docs)} Acts read; links {dict(named_by)}; most named:",
      "; ".join(f"{v['t']} {len(v['by'])}" for _, v in top))
