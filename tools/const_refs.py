"""Read every reference to the Constitution: in the Constitution itself, and in every modelled Act.

    python3 tools/const_refs.py build/constitution.json build/corpus:build/acts build/constitution-refs.json

What is read:
  article N; articles N, M and P; articles N to P; clause (2) of article N; sub-clause (a) of clause (1) of article N;
  article 22(4); clause (3) of this article, "clause (2)" alone (the article it is in); entry N of List I;
  the Seventh Schedule; paragraph N of the Sixth Schedule; Part IXA.
In an Act, a citation counts only when followed by "of the Constitution" (Acts also cite articles of treaties).

Each reference becomes {src_doc, src, src_path, raw, dst_doc, dst, dst_path, how}. dst_doc is
  "coi"        an article (dst = "21A", dst_path = "(1)(a)" or "")
  "coi-sch7"   an entry of the Seventh Schedule (dst = "I" | "II" | "III", dst_path = entry number or "")
  "coi-sch"    a Schedule (dst = "1".."12", dst_path = paragraph number or "")
  "coi-part"   a Part (dst = "III", "IXA", ...)
"""
import json, re, sys
from pathlib import Path

C = json.load(open(sys.argv[1], encoding="utf-8"))
ACTS = []
for d in sys.argv[2].split(":"):
    for f in sorted(Path(d).glob("*.json")):
        ACTS.append(json.load(open(f, encoding="utf-8")))

ORD = {w: i + 1 for i, w in enumerate(["First", "Second", "Third", "Fourth", "Fifth", "Sixth", "Seventh", "Eighth",
                                       "Ninth", "Tenth", "Eleventh", "Twelfth"])}
ARTNUMS = [a["num"] for a in C["sections"]]          # every article, in force or omitted, in order
NUM = r"\d{1,3}(?:-?[A-Z]{1,3})?\b"
SEP = r"\s*(?:,\s*(?:and\s+|or\s+)?|\s+and\s+|\s+or\s+|\s+to\s+)\s*"
LIST = rf"{NUM}(?:\s*\(\d+[A-Z]?\))?(?:{SEP}{NUM}(?:\s*\(\d+[A-Z]?\))?)*"
LAB = r"\((?:\d+[A-Z]?|[a-z]{1,4}|[ivxl]+)\)"
LABS = rf"{LAB}(?:{SEP}(?:(?:sub-)?clauses?\s+)?{LAB})*"
# [sub-clause (a) [or ...] of] [clause (1) [or ...] of] article(s) LIST
ART = re.compile(rf"(?:(?P<sc>sub-clauses?)\s+(?P<scl>{LABS})\s+of\s+)?(?:(?<!sub-)(?P<cl>clauses?)\s+(?P<cll>{LABS})\s+of\s+)?"
                 rf"\b[Aa]rticles?\s+(?P<arts>{LIST})")
OF_CONST = re.compile(r"^\s*(?:\(\d+\))?\s*of\s+the\s+Constitution\b")
MORE = rf"(?!{SEP}(?:(?:sub-)?clauses?\s+)?{LAB})"       # the label list is complete
THIS_ART = re.compile(rf"(?:(?:sub-clauses?)\s+(?P<scl>{LABS})\s+of\s+)?(?<!sub-)(?:clauses?)\s+(?P<cll>{LABS}){MORE}"
                      rf"(?P<tail>\s+of\s+this\s+article\b|(?!\s+(?:thereof|of\s+(?:article|the|this|that|paragraph|sub-|section|any|an?\b|such|entry|Part))))")
SUBS_ALONE = re.compile(rf"\bsub-clauses?\s+(?P<scl>{LABS}){MORE}(?!\s+of\b|\s+thereof\b)")
THEREOF = re.compile(rf"(?<!sub-)clauses?\s+(?P<cll>{LABS})\s+thereof\b")
ENTRY = re.compile(rf"\b[Ee]ntr(?:y|ies)\s+(?P<ents>{LIST})\s+of\s+(?:the\s+)?List\s+(?P<list>I{{1,3}})\b")
PLAB = r"\(\d{1,2}[A-Z]?\)"
PLABS = rf"{PLAB}(?:{SEP}{PLAB})*"
PNUM = r"\d{1,2}[A-Z]{0,2}\b"
PLIST = rf"{PNUM}(?:{SEP}{PNUM})*"
# [clause (a) of] [sub-paragraph (1) of] paragraph(s) N [of this Schedule | of the Sixth Schedule]
PARA = re.compile(rf"(?:(?<!sub-)clauses?\s+(?P<cll>{LABS})\s+of\s+)?(?:sub-paragraphs?\s+(?P<spl>{PLABS})\s+of\s+)?"
                  rf"\bparagraphs?\s+(?P<paras>{PLIST})(?P<of>\s+of\s+(?:this\s+Schedule|the\s+(?P<ord>" + "|".join(ORD) +
                  r")\s+Schedule(?P<tc>\s+to\s+the\s+Constitution)?))?")
SCHED = re.compile(r"\bthe\s+(?P<ord>" + "|".join(ORD) + r")\s+Schedule\b")
# inside a Schedule paragraph: "sub-paragraph (2) [of this paragraph]", "clause (c) [of this sub-paragraph]"
SUBPARA = re.compile(rf"(?:(?<!sub-)clauses?\s+(?P<cll>{LABS})\s+of\s+)?\bsub-paragraphs?\s+(?P<spl>{PLABS}){MORE}"
                     rf"(?!\s+of\s+(?:paragraph|the|that))")
DIST = re.compile(rf"^(?:\s*(?:,\s*)?(?:(?:and|or)\s+)?(?:(?:excluding|except)\s+the\s+\w+\s+proviso\s*)?(?:,\s*)?"
                  rf"(?:(?:and|or)\s+)?(?:(?<!sub-)clauses?\s+{LABS}\s+of\s+)?sub-paragraphs?\s+{PLABS})*"
                  rf"\s+of\s+paragraph\s+(?P<pn>{PNUM})")
CL_SUBPARA = re.compile(rf"(?<!sub-)\bclauses?\s+(?P<cll>{LABS}){MORE}(?P<tail>\s+of\s+this\s+sub-paragraph\b|"
                        rf"(?!\s+(?:thereof|of\b)))")
PART = re.compile(r"\bPart\s+(?P<part>[IVXL]+[A-Z]?)\b(?!\s+(?:of|to)\s+(?:the\s+)?(?:First|Second|Third|Fourth|Fifth|"
                  r"Sixth|Seventh|Eighth|Ninth|Tenth|Eleventh|Twelfth|this)\s+Schedule)(?!\s+of\s+the\s+table)")


def norm(n):
    return n.replace("-", "")


def key(n):
    m = re.fullmatch(r"(\d+)([A-Z]*)", norm(n))
    return (int(m.group(1)), m.group(2))


def expand(lst, universe=None):
    """'14, 19 and 21' -> ['14', '19', '21']; '239 to 241' -> every number in between that exists."""
    toks = re.split(r"(\s+to\s+|,|\s+and\s+|\s+or\s+)", lst)
    out, pending_to = [], False
    for t in toks:
        t = t.strip()
        if not t or t in (",", "and", "or"):
            continue
        if t == "to":
            pending_to = True
            continue
        m = re.match(rf"({NUM})\s*(\(\d+[A-Z]?\))?", t)
        if not m:
            continue
        n, sub = norm(m.group(1)), m.group(2) or ""
        if pending_to and out and universe:
            lo = key(out[-1][0])
            out += [(x, "range") for x in universe if lo < key(x) < key(n)]
        out.append((n, sub))
        pending_to = False
    return out


def expand_labs(s):
    """'(a) to (f)' -> (a) ... (f); '(i) to (iv)' roman; else the labels named."""
    out = []
    parts = re.split(r"\s+to\s+", s)
    for k, part in enumerate(parts):
        ls = re.findall(LAB, part)
        if k and out and ls:
            lo, hi = out[-1][0][1:-1], ls[0][1:-1]
            ROM = ["i", "ii", "iii", "iv", "v", "vi", "vii", "viii", "ix", "x", "xi", "xii"]
            if lo in ROM and hi in ROM:
                out += [(f"({x})", "") for x in ROM[ROM.index(lo) + 1:ROM.index(hi)]]
            elif len(lo) == 1 and len(hi) == 1 and lo.isalpha():
                out += [(f"({chr(c)})", "") for c in range(ord(lo) + 1, ord(hi))]
            elif lo.isdigit() and hi.isdigit():
                out += [(f"({c})", "") for c in range(int(lo) + 1, int(hi))]
        out += [(x, "") for x in ls]
    return out


def labs(s):
    return [x for x, _ in expand_labs(s)] if s else []


refs = []


def add(**r):
    refs.append(r)


def read(text, src_doc, src, src_path, in_constitution, sched=None, para=None, ctx_sp=None):
    """sched/para: the Schedule ("6") and paragraph ("14") the words are in, when they are in a Schedule."""
    taken = []
    for m in ART.finditer(text):
        tail = text[m.end():]
        if not in_constitution and not OF_CONST.match(tail):
            continue
        arts = expand(m.group("arts"), ARTNUMS)
        cls, scls = labs(m.group("cll")), labs(m.group("scl"))
        for n, sub in arts:
            inside = sub == "range"
            sub = "" if inside else sub
            paths = []
            if sub:
                paths = [sub]
            elif cls:
                paths = [c + s for c in cls for s in (scls or [""])]
            for p in paths or [""]:
                add(src_doc=src_doc, src=src, src_path=src_path, raw=m.group(0)[:200], dst_doc="coi", dst=n,
                    dst_path=p, how="inside a range" if inside else "")
        taken.append((m.start(), m.end()))
    if in_constitution and not sched:
        for m in THIS_ART.finditer(text):
            if any(a <= m.start() < b for a, b in taken):
                continue
            taken.append((m.start(), m.end()))
            for c in labs(m.group("cll")):
                for s in labs(m.group("scl")) or [""]:
                    add(src_doc=src_doc, src=src, src_path=src_path, raw=m.group(0)[:200], dst_doc="coi", dst=src,
                        dst_path=c + s, how="" if m.group("tail").strip() else "this article (implied)")
    if in_constitution and not sched:
        # "sub-clauses (a) to (f)" with no clause named: sub-clauses of the clause the words are in
        top = re.match(r"\(\d+[A-Z]?\)", src_path)
        for m in SUBS_ALONE.finditer(text):
            if any(a <= m.start() < b for a, b in taken):
                continue
            for lab in [x for x, _ in expand_labs(m.group("scl"))]:
                add(src_doc=src_doc, src=src, src_path=src_path, raw=m.group(0)[:200], dst_doc="coi", dst=src,
                    dst_path=(top.group(0) if top else "") + lab, how="this clause (implied)")
    for m in THEREOF.finditer(text):
        prior = [x for x in ART.finditer(text[:m.start()])]
        if prior and (in_constitution or OF_CONST.match(text[prior[-1].end():])):
            n = expand(prior[-1].group("arts"))[-1][0]
            for c in labs(m.group("cll")):
                add(src_doc=src_doc, src=src, src_path=src_path, raw=m.group(0)[:200], dst_doc="coi", dst=n,
                    dst_path=c, how="")
    for m in ENTRY.finditer(text):
        if not in_constitution and "Constitution" not in text[m.end():m.end() + 80]:
            continue
        for n, _ in expand(m.group("ents")):
            add(src_doc=src_doc, src=src, src_path=src_path, raw=m.group(0)[:200], dst_doc="coi-sch7",
                dst=m.group("list"), dst_path=n, how="")
    for m in PARA.finditer(text):
        here = sched if m.group("of") is None or "this" in m.group("of") else None
        if m.group("ord"):
            if not in_constitution and not (m.group("tc") or re.match(r"\s*(?:to|of)\s+the\s+Constitution", text[m.end():])):
                continue
            here = str(ORD[m.group("ord")])
        if here is None:
            continue
        taken.append((m.start(), m.end()))
        for pn, _ in expand(m.group("paras")):
            for sp in labs(m.group("spl")) or [""]:
                for c in labs(m.group("cll")) or [""]:
                    add(src_doc=src_doc, src=src, src_path=src_path, raw=m.group(0)[:200], dst_doc="coi-sch",
                        dst=here, dst_path=pn + sp + c, how="")
    for m in SCHED.finditer(text):
        if any(a <= m.start() < b for a, b in taken):
            continue
        if not in_constitution and not re.match(r"\s*(?:to|of)\s+the\s+Constitution", text[m.end():]):
            continue
        add(src_doc=src_doc, src=src, src_path=src_path, raw=m.group(0)[:200], dst_doc="coi-sch",
            dst=str(ORD[m.group("ord")]), dst_path="", how="")
    if sched and para:
        # the paragraph the words are in: "sub-paragraph (2) [of this paragraph]", "clause (c) [of this sub-paragraph]"
        top = re.match(r"\(\d+[A-Z]?\)", src_path[len(para):])
        if ctx_sp:                       # "(iii) in sub-paragraph (4)— (a) ... for clause (c)": clauses of (4)
            top = re.match(r".*", ctx_sp)
        for m in SUBPARA.finditer(text):
            if any(a <= m.start() < b for a, b in taken):
                continue
            taken.append((m.start(), m.end()))
            # a run of sub-paragraphs that ends "of paragraph N" belongs to N: "sub-paragraphs (1), (6),
            # sub-paragraph (6A) excluding the first proviso and sub-paragraph (7) of paragraph 2"
            d = DIST.match(text[m.end():])
            target = d.group("pn") if d else para
            for sp in labs(m.group("spl")):
                for c in labs(m.group("cll")) or [""]:
                    add(src_doc=src_doc, src=src, src_path=src_path, raw=m.group(0)[:200], dst_doc="coi-sch",
                        dst=sched, dst_path=target + sp + c, how="")
        for m in CL_SUBPARA.finditer(text):
            if any(a <= m.start() < b for a, b in taken):
                continue
            for c in labs(m.group("cll")):
                add(src_doc=src_doc, src=src, src_path=src_path, raw=m.group(0)[:200], dst_doc="coi-sch",
                    dst=sched, dst_path=para + (top.group(0) if top else "") + c,
                    how="" if m.group("tail").strip() else
                    f"in sub-paragraph {ctx_sp} (named by the unit above)" if ctx_sp else "this sub-paragraph (implied)")
    if in_constitution and not sched:
        for m in PART.finditer(text):
            add(src_doc=src_doc, src=src, src_path=src_path, raw=m.group(0)[:200], dst_doc="coi-part",
                dst=m.group("part"), dst_path="", how="")


for a in C["sections"]:
    for s in a["subs"]:
        read(s["text"], "coi", a["num"], s["path"], True)
PARA_SCHED = (2, 5, 6, 10)
for sc in C["schedules"]:
    n = str(sc["num"])
    if sc["lists"]:
        for lst, ents in sc["lists"].items():
            for e in ents:
                if not e["omitted"]:
                    read(e["text"], "coi-sch7", lst, e["num"], True, sched=n)
        continue
    for it in sc["items"]:
        if it["omitted"]:
            continue
        if sc["num"] in PARA_SCHED:
            for sub in it["subs"]:
                # the sub-paragraph a unit above names: "(iii) in sub-paragraph (4)—"
                ctx = next((re.match(r"in sub-paragraph (\(\d+[A-Z]?\))\s*[—–-]", u["text"]).group(1) for u in it["subs"]
                            if u["path"] and sub["path"].startswith(u["path"]) and u["path"] != sub["path"]
                            and re.match(r"in sub-paragraph (\(\d+[A-Z]?\))\s*[—–-]", u["text"])), None)
                read(sub["text"], "coi-sch", n, it["num"] + sub["path"], True, sched=n, para=it["num"], ctx_sp=ctx)
        elif sc["num"] != 9:              # the Ninth lists Acts by name; their sections are not the Constitution's
            read(it["text"], "coi-sch", n, it["num"], True, sched=n)
n_const = len(refs)
for act in ACTS:
    for sec in act["sections"]:
        for s in sec.get("subs", []):
            if "Constitution" in s.get("text", ""):
                read(s["text"], act["id"], str(sec["num"]), s["path"], False)

json.dump(refs, open(sys.argv[3], "w", encoding="utf-8"), ensure_ascii=False, indent=0)
from collections import Counter
print(f"{n_const} references in the Constitution, {len(refs) - n_const} from {len({r['src_doc'] for r in refs[n_const:]})} "
      f"Acts; by target: {dict(Counter(r['dst_doc'] for r in refs))}")
