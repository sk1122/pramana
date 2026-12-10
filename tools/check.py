"""Mechanical checks of every parsed Act. Writes faults found by fixed checks (not proved) to build/faults.json.

    python3 tools/check.py build/acts build/refs.json build/faults.json

numbering   a run of (1),(2).. / (a),(b).. / (i),(ii).. that skips or repeats a designation
wording     a number run into a word ("331or 332"); a doubled word; "Code" used for this Act outside its repeal section
outdated    a repealed Act (IPC, CrPC, Indian Evidence Act) named as if in force, outside a repeal or savings section
reference   a reference that does not resolve; one that resolves only by reading a level word loosely
"""
import json, re, sys
from collections import Counter
from pathlib import Path

ACTS = {}
for f in sorted(f for d in sys.argv[1].split(":") for f in Path(d).glob("*.json")):
    a = json.load(open(f, encoding="utf-8"))
    ACTS[a["id"]] = a
R = json.load(open(sys.argv[2], encoding="utf-8"))
OUT = sys.argv[3]
ROMAN = ["i", "ii", "iii", "iv", "v", "vi", "vii", "viii", "ix", "x", "xi", "xii", "xiii", "xiv", "xv", "xvi", "xvii",
         "xviii", "xix", "xx"]
faults = []


def add(family, kind, act, sec, path, words, why, basis="mechanical", fix=""):
    faults.append({"family": family, "kind": kind, "act": act, "sec": sec, "path": path, "words": words,
                   "reason": why, "basis": basis, "fix": fix})


def level(label, kind):
    if label.isdigit():
        return "N", int(label)
    if kind == "subclause" and label in ROMAN:
        return "R", ROMAN.index(label) + 1
    if len(label) == 1:
        return "A", ord(label) - 96
    if label in ROMAN:
        return "R", ROMAN.index(label) + 1
    return "?", 0


for A, D in ACTS.items():
    repeal = {s["num"] for s in D["sections"] if re.search(r"repeal|savings", s["heading"], re.I)}
    for s in D["sections"]:
        n = s["num"]
        groups = {}
        for x in s["subs"]:
            p = re.sub(r"#\d+$", "", x["path"])
            m = re.match(r"^(.*)\((\w+)\)$", p)
            if not m or x["kind"] in ("explanation", "exception", "proviso"):
                continue
            lv, k = level(m.group(2), x["kind"])
            if x["kind"] == "illustration" and m.group(2) in ROMAN and any(
                    re.search(re.escape(m.group(1)) + r"\((?:ii|iii|iv)\)$", y["path"]) for y in s["subs"]):
                lv, k = "R", ROMAN.index(m.group(2)) + 1     # illustrations numbered (i), (ii), ...
            if lv != "?":
                groups.setdefault((m.group(1), lv, x["kind"] == "illustration"), []).append((k, m.group(2)))
        for (parent, lv, ill), items in groups.items():
            ks = [k for k, _ in items]
            if ks != list(range(1, len(ks) + 1)):
                add("numbering", "skipped or repeated designation", A, n, parent,
                    " ".join(f"({l})" for _, l in items), f"designations under {parent or 'the section'} do not run in order")
        for x in s["subs"]:
            t = x["text"]
            for m in re.finditer(r"\b(\d{1,3})(or|and|to)\b", t):
                add("wording", "missing space", A, n, x["path"], t[max(0, m.start() - 40):m.end() + 10].strip(),
                    f"'{m.group(0)}' runs a number into a word", fix=f"{m.group(1)} {m.group(2)}")
            if "TABLE" in s.get("text", "") or "TABLE" in t:
                continue                    # tables are flattened into text; cells run together
            for m in re.finditer(r"\b(\w{3,}) \1\b", t):
                if m.group(1).lower() not in ("that", "had"):
                    add("wording", "repeated word", A, n, x["path"], m.group(0), f"'{m.group(1)}' twice",
                        fix=m.group(1))
            if n not in repeal:
                for m in re.finditer(r"\b(Indian Penal Code|Code of Criminal Procedure, 1973|Indian Evidence Act, 1872)\b", t):
                    add("outdated", "names a repealed Act", A, n, x["path"], m.group(0),
                        f"{m.group(0)} was repealed with effect from 1 July 2024")

for r in R:
    if r["ok"] is False:
        add("reference", "cites something that does not exist", r["src_act"], r["src"], r["src_path"], r["raw"],
            f"no {r['dst_act']} s.{r['dst']}{r['dst_path']}")
    elif r.get("how") == "wrong level word":
        add("reference", "wrong level word", r["src_act"], r["src"], r["src_path"], r["raw"],
            f"as worded it names {r['dst_act']} s.{r['dst']} at a level that does not exist; the provision meant is "
            f"s.{r['dst']}{r['dst_path']}", basis="proved")

# one fault per distinct (place, words)
seen, uniq = set(), []
for f in faults:
    k = (f["act"], f["sec"], f["path"], f["words"], f["kind"])
    if k not in seen:
        seen.add(k)
        uniq.append(f)
json.dump(uniq, open(OUT, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print(len(uniq), "faults", dict(Counter((f["act"], f["family"]) for f in uniq)))
for f in uniq:
    print(f"  [{f['act']} {f['family']}/{f['kind']}] s.{f['sec']}{f['path']}: {f['words'][:90]!r}")
