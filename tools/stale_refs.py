"""Read every citation of a repealed criminal code in other central Acts.

    python3 tools/stale_refs.py build/corpus-official build/old build/stale/citations.json

The source is a folder of Act JSON (the official India Code text, from tools/load_official_corpus.py), or a
lexifina/india-law folder of Markdown sections (unofficial; kept only for comparison).

A citation is the name of a repealed code (IPC 1860, CrPC 1973, CrPC 1898, Indian Evidence Act 1872) and the chain of
designators just before it ("sub-section (2) of section 197 of the Code of Criminal Procedure, 1973"; "sections 193
and 228, and for the purposes of section 196, of the Indian Penal Code"). Only the unbroken chain right before the
name is read, so a designator of another Act is not taken by mistake. A name with no chain is a citation of the
whole code. State amendments printed under a section are read but marked, since they are not central law.
"""
import json, re, sys
from collections import Counter
from pathlib import Path

ROOT, OLD, OUT = Path(sys.argv[1]), Path(sys.argv[2]), Path(sys.argv[3])
OLDIDX = {a: [s["num"] for s in json.load(open(OLD / f"{a}.json", encoding="utf-8"))["sections"]]
          for a in ("ipc", "crpc", "iea")}
NEW = ("bharatiya-nyaya-sanhita-2023", "bharatiya-nagarik-suraksha-sanhita-2023", "bharatiya-sakshya-adhiniyam-2023")

NAMES = [  # (code, pattern); order matters: the dated CrPC names before the bare one
    ("ipc", r"Indian Penal Code(?:,? 1860)?(?:\s*\(\s*(?:Act\s+)?(?:No\.\s*)?XLV of 1860\s*\)|\s*\(\s*(?:Act\s+)?45 of 1860\s*\))?"),
    ("crpc", r"Code of Criminal Procedure,? 1973(?:\s*\(\s*(?:Act\s+)?2 of 1974\s*\))?"),
    ("crpc1898", r"Code of Criminal Procedure,? 1898(?:\s*\(\s*(?:Act\s+)?(?:V|5) of 1898\s*\))?"),
    ("crpc?", r"Code of Criminal Procedure(?:\s*\(\s*(?:Act\s+)?2 of 1974\s*\))?"),
    ("iea", r"Indian Evidence Act(?:,? 1872)?(?:\s*\(\s*(?:Act\s+)?(?:1|I) of 1872\s*\))?"),
]
NAME_RE = re.compile("|".join(f"(?P<{c.replace('?', 'Q')}>{p})" for c, p in NAMES))
WORDS = {"section", "sections", "sub-section", "sub-sections", "clause", "clauses", "sub-clause", "sub-clauses",
         "chapter", "chapters", "and", "or", "to", "of", "for", "the", "purposes", "(both", "both", "inclusive)",
         "inclusive", "with", "read", "proviso", "explanation"}
DESIG = re.compile(r"^(?:\(?\d{1,3}[A-Z]{0,4}\)?|\([a-z]{1,5}\)|\([0-9]{1,3}[A-Z]?\)|[IVXL]{1,7}[A-Z]?)[,;]?$")


def clean(t):
    t = re.sub(r"(?<![\w\]])\d{1,2}\[", "", t)            # amendment markers "2[" ... "]"
    t = t.replace("]", "")
    t = re.sub(r"\*\s*\*\s*\*", " ", t)
    return re.sub(r"[ \t]+", " ", t)


def chain_before(text, end):
    """The unbroken run of designator words that ends at `end` (just before the code's name)."""
    toks = list(re.finditer(r"\S+", text[:end]))
    i = len(toks)
    while i > 0:
        w = toks[i - 1].group(0)
        if w.lower().strip(",;") in WORDS or DESIG.match(w):
            i -= 1
        else:
            break
    if i == len(toks):
        return ""
    s = text[toks[i].start():end]
    m = re.search(r"\b(?:sub-sections?|sections?|clauses?|sub-clauses?|Chapters?|proviso|Explanation)\b", s, re.I)
    return s[m.start():].strip() if m else ""


def read_chain(chain, code):
    """Sections and chapters named by a chain, with the sub-section path where one is given."""
    secs, chaps, pend_path = [], [], ""
    for m in re.finditer(r"(?P<lvl>sub-sections?|sections?|clauses?|sub-clauses?|Chapters?)\s+(?P<list>(?:(?:\(?\d{1,3}[A-Z]{0,4}\)?|\([a-z]{1,5}\)|[IVXL]{1,7}[A-Z]?)"
                         r"(?:\s*,\s*|\s+(?:and|or|to)\s+|\s*,\s*(?:and|or)\s+)?)+)", chain, re.I):
        lvl = m.group("lvl").lower()
        items = re.findall(r"\(?\d{1,3}[A-Z]{0,4}\)?|\([a-z]{1,5}\)|\b[IVXL]{1,7}[A-Z]?\b|\bto\b", m.group("list"))
        items = [x for x in items if x not in ("and", "or")]
        if lvl.startswith("chapter"):
            chaps += [x for x in items if re.fullmatch(r"[IVXL]+[A-Z]?", x)]
        elif lvl.startswith("section"):
            got = []
            for j, x in enumerate(items):
                if x == "to" and got and j + 1 < len(items):
                    lo, hi = got[-1], items[j + 1]
                    ns = OLDIDX.get(code, [])
                    if lo in ns and hi in ns:
                        got += ns[ns.index(lo) + 1:ns.index(hi)]
                elif re.fullmatch(r"\d{1,3}[A-Z]{0,4}", x):
                    got.append(x)
            for g in got:
                secs.append({"sec": g, "path": pend_path})
            pend_path = ""
        else:                                    # sub-section / clause: a path for the section that follows
            pend_path = "".join(x if x.startswith("(") else f"({x})" for x in items if x != "to")
    return secs, chaps


def sections():
    """(act id, year, section, text of the section) for every Act, from either source."""
    for p in sorted(ROOT.glob("*.json")):
        a = json.load(open(p, encoding="utf-8"))
        if a["id"] in NEW or re.match(r"bharatiya-", a["id"]):
            continue
        m = re.search(r"-(\d{4})$", a["id"])
        for sec in a["sections"]:
            if not sec.get("omitted"):
                yield a["id"], int(m.group(1)) if m else 0, str(sec["num"]), sec["text"]
    for act in sorted(p for p in ROOT.iterdir() if p.is_dir() and p.name not in NEW):
        m = re.search(r"-(\d{4})$", act.name)
        for f in sorted(act.glob("sec-*.md")):
            raw = re.split(r"\nNotes in the official text", f.read_text(encoding="utf-8"))[0]   # drop amendment notes
            yield act.name, int(m.group(1)) if m else 0, re.sub(r"^sec-0*", "", f.stem).replace("-", "").upper(), raw


cites = []
for act_name, year, sec, raw in sections():
    body, _, state = raw.partition("STATE AMENDMENT")
    if True:
        for part, is_state in ((body, False), (state, True)):
            lines = [l for l in part.splitlines() if not re.match(r"^-?\s*\d+\.\s+(?:Subs|Ins|Omitted|Added|Rep)\.?\s+by\b", l)]
            text = clean(" ".join(l for l in lines if not l.startswith("# ")))
            for nm in NAME_RE.finditer(text):
                code = next(k for k, v in nm.groupdict().items() if v).replace("Q", "?")
                if code == "crpc?":                # undated: the 1973 Code in an Act made after it, else the 1898 Code
                    code = "crpc" if year >= 1974 else "crpc1898"
                before = text[:nm.start()]
                pre = re.search(r"(?:\bof\s+|\bunder\s+|\bin\s+)?(?:the\s+)?(?:said\s+)?$", before)
                if re.search(r"\bsaid\s+$", before):
                    continue
                chain = chain_before(text, pre.start())
                secs, chaps = read_chain(chain, code) if chain else ([], [])
                cites.append({"src_act": act_name, "year": year, "src": sec, "state_amendment": is_state,
                              "code": code, "secs": secs, "chapters": chaps,
                              "level": "section" if secs else "chapter" if chaps else "act",
                              "raw": (chain + " of the " if chain else "") + nm.group(0),
                              "context": text[max(0, nm.start() - 160):nm.end() + 60].strip()})

OUT.parent.mkdir(parents=True, exist_ok=True)
json.dump(cites, open(OUT, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
c = [x for x in cites if not x["state_amendment"]]
print(len(cites), "citations,", len(c), "in central text, in", len({x["src_act"] for x in c}), "Acts")
print(" by code:", dict(Counter(x["code"] for x in c)))
print(" by level:", dict(Counter((x["code"], x["level"]) for x in c)))
print(" distinct old sections cited:", {k: len({s["sec"] for x in c if x["code"] == k for s in x["secs"]})
                                         for k in ("ipc", "crpc", "crpc1898", "iea")})
