"""Read every cross-reference out of the words of every parsed Act, and resolve it against every parsed Act.

    python3 tools/refs.py build/acts build/refs.json

A reference is a chain of designators in English order:
    "clause (a) of sub-section (2) of section 330"   -> section 330, path (2)(a)
    "sub-sections (2), (3) and (4) of section 309"   -> three targets
    "sections 303 to 306"                            -> four targets
    "sub-section (1)"                                -> this section, path (1)
    "clause (a) of the first proviso to sub-section (1)" -> this section, path (1)/proviso(a)
    "this section", "the said section"               -> this section (recorded, always resolves)

Which Act a reference points into is read in two passes. Pass one reads each piece and any Act named right after it
("... of the Bharatiya Nagarik Suraksha Sanhita, 2023", "... of that Sanhita") or right before its list ("sections of
the Bharatiya Nyaya Sanhita, 2023, namely, 103, 105, ..."). Pass two carries an Act named at the end of a list back to
every piece of the list ("sub-section (2) of section 117, sub-section (2) of section 191 and section 195 of the
Bharatiya Nyaya Sanhita, 2023"). "the said Sanhita" and "that Sanhita" mean the Act last named in the section.
A reference into an Act that is parsed is resolved; into any other Act it is recorded as external.
"""
import json, re, sys
from collections import Counter
from pathlib import Path

ACTS = {}
for f in sorted(f for d in sys.argv[1].split(":") for f in Path(d).glob("*.json")):
    a = json.load(open(f, encoding="utf-8"))
    ACTS[a["id"]] = a
OUT = Path(sys.argv[2])
PATHS = {(a, str(s["num"])): {re.sub(r"#\d+$", "", x["path"]) for x in s["subs"]} for a, d in ACTS.items() for s in d["sections"]}
SECS = {a: {str(s["num"]) for s in d["sections"]} for a, d in ACTS.items()}
LAST = {a: max((int(re.match(r"\d+", str(s["num"])).group()) for s in d["sections"]), default=0) for a, d in ACTS.items()}
CHAPTERS = {(a, c["num"]) for a, d in ACTS.items() for c in d["chapters"]}
DEFN = {a: next((str(s["num"]) for s in d["sections"] if s["heading"].rstrip(".").lower() in ("definitions", "interpretation")),
                None) for a, d in ACTS.items()}


def norm_title(t):
    return re.sub(r"[\s,]+", " ", t or "").strip().lower()


TITLES = {norm_title(d["act"]): a for a, d in ACTS.items()}
ACT_NAME = (r"(?:the\s+)?((?:(?:[A-Z][\w’'.-]*|\([A-Z][^)]*\)),?\s+(?:(?:of|and|for|the|to|in|on|by|from|with)\s+){0,2})*?"
            r"(?:Act|Sanhita|Code|Adhiniyam|Constitution)"
            r"(?:\s*\([^)]*\))?(?:\s*(?:of|for)\s+[A-Z][\w ]+?)?(?:,\s*\d{4})?)")
LVL = {"section": 0, "sections": 0, "Section": 0, "Sections": 0, "sub-section": 1, "sub-sections": 1, "clause": 2, "clauses": 2,
       "sub-clause": 3, "sub-clauses": 3, "Chapter": -1, "Chapters": -1}
KW = r"(?:sub-sections?|sub-clauses?|[Ss]ections?|clauses?|Chapters?)"
ITEM = r"(?:\(\w{1,5}\)|\d{1,3}[A-Z]{0,3}\b|[IVXL]+[A-Z]{0,2}\b)"
LIST = rf"{ITEM}(?:\s*(?:\(both inclusive\))?\s*(?:,|and|or|to)\s*(?:namely,\s*)?{ITEM})*"
PIECE = re.compile(rf"\b({KW})\s*(?:of\s+{ACT_NAME}\s*,\s*namely,\s*|,\s*namely,\s*)?({LIST})")
OF_PIECE = re.compile(rf"^\s*,?\s*of\s+({KW})\s*({ITEM})")
READ_WITH = r"(?:\s*\(read with section \d+\))?"
EXTERNAL = re.compile(rf"^{READ_WITH}\s*,?\s*of\s+{ACT_NAME}")
THAT_SEC = re.compile(r"^\s*(?:of\s+(?:that|the said)\s+section\b|thereof\b)")
NAMED_ACT = re.compile(rf"\b{ACT_NAME}")
THAT_SUB = re.compile(r"^\s*(?:\(both inclusive\)\s*)?of\s+(?:that|the said)\s+sub-section\b")
# "clause (b) of sub-regulation (1) of regulation 2", "paragraph 3 of the Schedule": not a section of an Act
NOT_SECTION = re.compile(r"^\s*(?:\(both inclusive\)\s*)?,?\s*(?:of|in)\s+(?:the\s+)?(?:sub-regulation|regulation|sub-rule|rule|"
                         r"sub-paragraph|paragraph|article|entry|item|Schedule|Part|Form|Table|Appendix|First|Second|Third|"
                         r"Fourth|Fifth|Sixth|Seventh|Eighth|Ninth|Tenth|Eleventh|Twelfth)\b")
# "within the meaning of sections 193 and 228, and for the purposes of section 196, of the Indian Penal Code":
# the Act is named after the whole phrase
LATER_ACT = re.compile(rf"^[^.;:]{{0,160}}?\b(?:of|to|under)\s*,?\s+{ACT_NAME}")
SAID = re.compile(r"^(?:\s*\(read with section \d+\))?\s*of\s+(?:that|the said)\s+(Act|Sanhita|Code|Adhiniyam)\b")
SAID_PROVISO = re.compile(r"\bclauses?\s+\(([a-z])\)\s+of\s+the\s+said\s+proviso")
ARTICLE = re.compile(r"^\s*of\s+[Aa]rticle\s+\d+[A-Z]?(?:\s+of\s+the\s+Constitution(?:\s+of\s+India)?)?")
ROMAN = ["i", "ii", "iii", "iv", "v", "vi", "vii", "viii", "ix", "x", "xi", "xii", "xiii", "xiv", "xv", "xvi", "xvii",
         "xviii", "xix", "xx", "xxi", "xxii", "xxiii", "xxiv", "xxv"]
AMENDING = re.compile(r"shall be (?:substituted|inserted|omitted|added|renumbered)|shall be re-?lettered")
THIS = re.compile(r"\b(this|the said|that|the preceding|the last preceding)\s+(section|sub-section|clause|Chapter)\b")
SELF_ACT = re.compile(r"^(?:this|the said) (?:Sanhita|Adhiniyam|Act|Code)$")
# the gap between two pieces of one list
LIST_GAP = re.compile(r"^[\s,]*(?:\((?:both inclusive|read with section \d+)\)\s*)?[\s,]*(?:and|or)?\s*"
                      r"(?:(?:punishable\s+)?under\s+)?(?:any\s+of\s+)?$")
PROVISO = re.compile(r"\b(clauses?)\s+\(([a-z])\)(?:\s+(?:and|or)\s+\(([a-z])\))?\s+of\s+the\s+(first\s+|second\s+)?proviso\s+to\s+"
                     r"sub-section\s+\((\d+[A-Z]*)\)(?:\s+of\s+section\s+(\d{1,3}[A-Z]{0,3}))?")
EXPL = re.compile(r"\b(?:clauses?\s+(\([a-z]\))(?:\s+and\s+\([a-z]\))?\s+of\s+)?(?:the\s+)?Explanation\s*(\d*)\s+to\s+"
                  r"(?:sub-section\s+\((\d+[A-Z]*)\)\s+of\s+)?section\s+(\d{1,3}[A-Z]{0,3})")
EXC = re.compile(r"\bException\s*(\d*)\s+(?:of|to)\s+section\s+(\d{1,3}[A-Z]{0,3})")


def expand(lst):
    """'(2), (3) and (4)' -> ['2','3','4']; '303 to 306' -> 303..306."""
    toks = re.findall(rf"{ITEM}|\bto\b", re.sub(r"\(both inclusive\)", "", lst))
    out, i = [], 0
    while i < len(toks):
        t = toks[i]
        if t == "to" and out and i + 1 < len(toks):
            a, b = out[-1], toks[i + 1].strip("()")
            if a.isdigit() and b.isdigit():
                out.extend(str(k) for k in range(int(a) + 1, int(b) + 1))
            elif a in ROMAN and b in ROMAN and ROMAN.index(a) < ROMAN.index(b) and (a != "i" or b not in "jklmnopqrstuvwxyz" or b == "v" or b == "x"):
                out.extend(ROMAN[ROMAN.index(a) + 1:ROMAN.index(b) + 1])         # "(i) to (v)"
            elif len(a) == 1 and len(b) == 1 and a.isalpha():
                out.extend(chr(k) for k in range(ord(a) + 1, ord(b) + 1))
            else:
                out.append(b)
            i += 2
            continue
        out.append(t.strip("()"))
        i += 1
    return out


def resolve(act, sec, sub, clause, subclause, src_act, src_sec, src_path):
    """(exists, path, how): how is '' for an exact match, or names the looser reading that found it."""
    sec = str(sec)
    if (act, sec) not in PATHS:
        return False, "", ""
    parts = [p for p in (sub, clause, subclause) if p]
    path = "".join(f"({p})" for p in parts)
    paths = PATHS[(act, sec)]
    if not parts or path in paths:
        return True, path, ""
    same = act == src_act and sec == str(src_sec)
    if sub is None and same:
        # cited from inside the section without its outer designators: try each enclosing unit, innermost first
        # (clause (a) from inside (2) -> (2)(a); sub-clause (i) from inside (1)(b)(iii) -> (1)(b)(i))
        units = re.findall(r"\(\w+\)", src_path.split("/")[0])
        for k in range(len(units), 0, -1):
            cand = "".join(units[:k]) + path
            if cand in paths:
                return True, cand, ""
    if sec == DEFN.get(act) and sub is None and clause:
        for pre in ("", "(1)"):                         # definitions numbered (1).. or lettered under (1)
            p2 = pre + f"({clause})" + (f"({subclause})" if subclause else "")
            if p2 in paths:
                return True, p2, ""
    if sub is None and clause and not same:
        # "clause (a) of section N" where N's clauses sit inside its only sub-section
        hits = [p for p in paths if p.endswith(path) and "/" not in p and p.count("(") == len(parts) + 1]
        if len(hits) == 1:
            return True, hits[0], ""
    if clause and not subclause:
        # "clause (i) of sub-section (1)" where (i) is a sub-clause of a clause of (1): the wrong level word
        hits = [p for p in paths
                if re.fullmatch(re.escape(f"({sub})" if sub else "") + r"\(\w+\)" + re.escape(f"({clause})"), p)]
        if len(hits) == 1:
            return True, hits[0], "wrong level word"
    if clause and not sub and re.fullmatch(r"\d+[A-Z]*", clause):
        # "clause (2) of section 3" for a numbered sub-section
        p2 = f"({clause})" + (f"({subclause})" if subclause else "")
        if p2 in paths:
            return True, p2, "wrong level word"
    if sub in ("I", "l", "J"):
        # "(I)" printed for "(1)"
        ok, p2, _ = resolve(act, sec, "1", clause, subclause, src_act, src_sec, src_path)
        if ok:
            return True, p2, "misprint"
    return False, path, ""


refs = []


def add(**r):
    r.setdefault("how", "")
    refs.append(r)


for A, D in ACTS.items():
    for s in D["sections"]:
        n = s["num"]
        earlier = []                       # places cited earlier in this section, for "the said sub-section (4)"
        last_act = None                    # the Act last named in this section, for "the said Sanhita"
        for x in s["subs"]:
            text, src_path = x["text"], re.sub(r"#\d+$", "", x["path"])
            base = dict(src_act=A, src=n, src_path=src_path)
            spans = []
            for m in PROVISO.finditer(text):
                sec = m.group(6) or str(n)
                suffix = "#2" if (m.group(4) or "").startswith("second") else ""
                for lab in filter(None, (m.group(2), m.group(3))):
                    p = f"({m.group(5)})/proviso{suffix}({lab})"
                    ok = p in PATHS.get((A, str(sec)), ())
                    add(**base, raw=m.group(0), kind="internal", dst_act=A, dst=sec, dst_path=p, external=None, ok=ok)
                spans.append((m.start(), m.end()))
            last_prov = None
            for m in PROVISO.finditer(text):
                last_prov = (m.group(6) or str(n),
                             f"({m.group(5)})/proviso" + ("#2" if (m.group(4) or "").startswith("second") else ""))
            for m in SAID_PROVISO.finditer(text):
                if last_prov:
                    sec, p = last_prov[0], last_prov[1] + f"({m.group(1)})"
                    add(**base, raw=m.group(0), kind="internal", dst_act=A, dst=sec, dst_path=p, external=None,
                        ok=p in PATHS.get((A, str(sec)), ()))
                    spans.append((m.start(), m.end()))
            for m in EXPL.finditer(text):
                sec = m.group(4)
                pre = f"({m.group(3)})" if m.group(3) else ""
                want = r"/expl" + (m.group(2) or "1") + r"$"
                cands = [p for p in PATHS.get((A, str(sec)), ()) if re.search(want, p) and (not pre or p.startswith(pre))]
                add(**base, raw=m.group(0), kind="internal", dst_act=A, dst=sec,
                    dst_path=min(cands, key=len) if cands else pre + "/expl" + (m.group(2) or "1"),
                    external=None, ok=bool(cands))
                spans.append((m.start(), m.end()))
            for m in EXC.finditer(text):
                sec, want = m.group(2), "/exc" + (m.group(1) or "1")
                cands = [p for p in PATHS.get((A, str(sec)), ()) if p.endswith(want)]
                add(**base, raw=m.group(0), kind="internal", dst_act=A, dst=sec, dst_path=cands[0] if cands else want,
                    external=None, ok=bool(cands))
                spans.append((m.start(), m.end()))
            for m in THIS.finditer(text):
                add(**base, raw=m.group(0), kind="self", dst_act=A, dst=n, dst_path="", external=None, ok=True)

            # Pass one: pieces, each with the Act named next to it, if any.
            pieces, pos = [], 0
            for m in PIECE.finditer(text):
                if m.start() < pos or any(a <= m.start() < b for a, b in spans):
                    continue
                kw, pre_act, lst = m.group(1), m.group(2), m.group(3)
                level, end = LVL[kw], m.end()
                while True:     # "sub-section (1) or sub-section (2) of section 64": one list, one outer chain
                    mj = re.match(rf"^\s*(?:,\s*)?(?:or|and)?\s*({KW})\s+({LIST})", text[end:])
                    if not mj or LVL[mj.group(1)] != level:
                        break
                    lst, end = lst + ", " + mj.group(2), end + mj.end()
                outer = {}
                while True:
                    mo = OF_PIECE.match(text[end:])
                    if not mo:
                        break
                    outer[LVL[mo.group(1)]] = mo.group(2).strip("()")
                    end += mo.end()
                trailing = []
                if 0 in outer or level == 0:
                    while True:     # "... of section 127, 222, 230 ...": bare numbers continue the list of sections
                        mt = re.match(r"^\s*,?\s*(?:and\s+|or\s*)?(\d{1,3})\b(?!\s*(?:years?|months?|days?|persons?|rupees|of\s+\d{4}))",
                                      text[end:])
                        if not mt:
                            break
                        trailing.append(mt.group(1))
                        end += mt.end()
                that = THAT_SEC.match(text[end:])
                if that:
                    end += that.end()
                that_sub = None if that else THAT_SUB.match(text[end:])
                if that_sub:
                    end += that_sub.end()
                art = ARTICLE.match(text[end:])
                ext = None if art else EXTERNAL.match(text[end:])
                said = None if (art or ext) else SAID.match(text[end:])
                act_end = end + (art.end() if art else ext.end() if ext else said.end() if said else 0)
                named = None            # ("act", id) | ("ext", name) | None
                for nm in (pre_act, ext.group(1) if ext else None):
                    if nm:
                        nm = nm.strip()
                        if SELF_ACT.match(nm):
                            named = ("act", A)
                        elif norm_title(nm) in TITLES:
                            named = ("act", TITLES[norm_title(nm)])
                        elif re.match(r"^(?:that|the said) (?:Sanhita|Adhiniyam|Act|Code)$", nm):
                            named = ("act", last_act) if last_act else ("ext", "(" + nm + ")")
                        else:
                            named = ("ext", nm)
                if art:
                    named = ("ext", "Constitution of India")
                if said:
                    named = ("act", last_act) if last_act else ("ext", "(that " + said.group(1) + ")")
                    # the nearest Act named before it in the same provision, if any
                    near = [x.group(1).strip() for x in NAMED_ACT.finditer(text[:m.start()])
                            if not re.match(r"^(?:this|that|the said)\b", x.group(1).strip())]
                    near = [x for x in near if x.endswith(said.group(1)) or re.search(r",\s*\d{4}$", x)]
                    if near:
                        nm = near[-1]
                        # "Chapter X of the Bharatiya Nyaya Sanhita, 2023" -> "Bharatiya Nyaya Sanhita, 2023"
                        for cut in re.finditer(r"\bof\s+(?:the\s+)?", nm):
                            if norm_title(nm) in TITLES:
                                break
                            if norm_title(nm[cut.end():]) in TITLES:
                                nm = nm[cut.end():]
                                break
                        named = ("act", TITLES[norm_title(nm)]) if norm_title(nm) in TITLES else ("ext", nm)
                if named and named[0] == "act" and named[1] != A:
                    last_act = named[1]
                pieces.append(dict(namely=bool(pre_act), start=m.start(), end=end, act_end=act_end, level=level, items=expand(lst),
                                   outer=outer, trailing=trailing, that=bool(that), that_sub=bool(that_sub), named=named,
                                   raw=text[m.start():act_end]))
                pos = act_end
            # Pass two: an Act named at the end of a list belongs to every piece of the list.
            for i in range(len(pieces) - 2, -1, -1):
                p, q = pieces[i], pieces[i + 1]
                if p["named"] is None and q["named"] is not None and LIST_GAP.match(text[p["act_end"]:q["start"]]):
                    p["named"] = q["named"]
            # A list opened with "sections of <Act>, namely," carries its Act forward through the list.
            for i in range(1, len(pieces)):
                p, q = pieces[i - 1], pieces[i]
                if q["named"] is None and p["named"] is not None and p.get("namely") and \
                        LIST_GAP.match(text[p["act_end"]:q["start"]]):
                    q["named"], q["namely"] = p["named"], True
            # Resolve.
            prev = None                 # (act, section) of the previous target, for "thereof", "of that section"
            for p in pieces:
                ext_name = p["named"][1] if p["named"] and p["named"][0] == "ext" else None
                tgt_act = p["named"][1] if p["named"] and p["named"][0] == "act" else A
                if p["level"] == -1:
                    for it in p["items"]:
                        add(**base, raw=p["raw"], kind="chapter", dst_act=tgt_act, dst=None, dst_path=it,
                            external=ext_name, ok=(tgt_act, it) in CHAPTERS or bool(ext_name))
                    continue
                items = [(it, False) for it in p["items"]] + [(t, True) for t in p["trailing"]]
                for it, is_sec in items:
                    tgt = {0: None, 1: None, 2: None, 3: None}
                    if is_sec:
                        tgt[0] = it
                    else:
                        tgt[p["level"]] = it
                        for lv, v in p["outer"].items():
                            if lv < p["level"]:
                                tgt[lv] = v
                    act = tgt_act
                    if p["that"] and prev and not p["named"]:
                        act, tgt[0] = prev[0], str(prev[1])
                    if p["that_sub"] and prev and not p["named"] and prev[2]:
                        act, tgt[0], tgt[1] = prev[0], str(prev[1]), prev[2]
                    if ext_name:
                        sec = tgt[0] if tgt[0] and re.fullmatch(r"\d+[A-Z]*", tgt[0]) else None
                        add(**base, raw=p["raw"], kind="external", dst_act=None, dst=sec,
                            dst_path="".join(f"({tgt[k]})" for k in (1, 2, 3) if tgt[k]), external=ext_name, ok=None)
                        continue
                    implicit = tgt[0] is None
                    if tgt[0] is None:
                        tgt[0] = str(n)
                    if not re.fullmatch(r"\d+[A-Z]*", tgt[0]):
                        continue
                    sec = tgt[0]
                    prev = (act, sec, tgt[1])
                    ok, path, how = resolve(act, sec, tgt[1], tgt[2], tgt[3], A, n, src_path)
                    if not ok and not p["named"]:
                        la = LATER_ACT.match(text[p["act_end"]:])
                        nm = la.group(1).strip() if la else ""
                        if la and not SELF_ACT.match(nm) and not re.match(r"^(?:that|the said) ", nm):
                            if norm_title(nm) in TITLES and TITLES[norm_title(nm)] != A:
                                act2 = TITLES[norm_title(nm)]
                                ok2, path2, _ = resolve(act2, sec, tgt[1], tgt[2], tgt[3], A, n, src_path)
                                add(**base, raw=p["raw"], kind="cross", dst_act=act2, dst=sec, dst_path=path2,
                                    external=None, ok=ok2, how="Act named later in the sentence")
                            else:
                                add(**base, raw=p["raw"], kind="external", dst_act=None, dst=sec,
                                    dst_path="".join(f"({tgt[k]})" for k in (1, 2, 3) if tgt[k]), external=nm,
                                    ok=None, how="Act named later in the sentence")
                            continue
                    if not ok and not p["named"] and re.search(r"\bsaid\s+$", text[:p["start"]]):
                        # "the said sub-section (4)": the sub-section cited earlier in this section
                        want = "".join(f"({tgt[k]})" for k in (1, 2, 3) if tgt[k])
                        hit = next((e for e in reversed(earlier) if e[2] == want and (e[0], e[1]) != (A, str(n))), None)
                        if hit:
                            act, sec, path, ok, how = hit[0], hit[1], hit[2], True, "the said: cited earlier"
                    if not ok and not p["named"] and NOT_SECTION.match(text[p["end"]:]):
                        add(**base, raw=p["raw"], kind="external", dst_act=None, dst=None,
                            dst_path="".join(f"({tgt[k]})" for k in (1, 2, 3) if tgt[k]),
                            external="(a regulation, rule, Schedule or article)", ok=None, how="not a section")
                        continue
                    if not ok and not p["named"] and act == A and str(sec) not in SECS.get(A, ()) and \
                            int(re.match(r"\d+", str(sec)).group()) > LAST.get(A, 10 ** 6):
                        # beyond the Act's last section: another Act, named elsewhere in the provision
                        add(**base, raw=p["raw"], kind="external", dst_act=None, dst=sec,
                            dst_path="".join(f"({tgt[k]})" for k in (1, 2, 3) if tgt[k]),
                            external="(an Act named elsewhere)", ok=None, how="beyond the last section")
                        continue
                    if not ok and not p["named"] and AMENDING.search(text):
                        add(**base, raw=p["raw"], kind="external", dst_act=None, dst=sec,
                            dst_path="".join(f"({tgt[k]})" for k in (1, 2, 3) if tgt[k]),
                            external="(an Act this provision amends)", ok=None, how="amending text")
                        continue
                    if not ok and not p["named"] and implicit and earlier:
                        # "clauses (a) to (d) of sub-section (1) of section 56, the punishments specified in clause (c)":
                        # the section (and sub-section) cited last
                        for e in reversed(earlier):
                            if (e[0], e[1]) == (A, str(n)):
                                continue
                            unit = re.match(r"\((\w+)\)", e[2])
                            sub_e = tgt[1] or (unit.group(1) if unit and tgt[2] else None)
                            ok2, path2, _ = resolve(e[0], e[1], sub_e, tgt[2], tgt[3], A, n, src_path)
                            if ok2:
                                act, sec, path, ok, how = e[0], e[1], path2, True, "section cited earlier in the provision"
                            break
                    if not ok and not p["named"] and last_act and last_act != A:
                        # "Section 117 of the Bharatiya Nyaya Sanhita, 2023 provides that whoever, except in the case
                        # provided for by sub-section (2) of section 122, ...": an Act named earlier in the provision
                        ok2, path2, _ = resolve(last_act, sec, tgt[1], tgt[2], tgt[3], A, n, src_path)
                        if ok2:
                            act, ok, path, how = last_act, True, path2, "Act inferred from context"
                    add(**base, raw=p["raw"], kind="internal" if act == A else "cross", dst_act=act, dst=sec,
                        dst_path=path, external=None, ok=ok, how=how)
                    if ok:
                        earlier.append((act, str(sec), path))

# Section numbers go out as numbers when they are plain digits (the Gazette Acts), else as strings ("10A").
for r in refs:
    if isinstance(r.get("dst"), str) and r["dst"].isdigit():
        r["dst"] = int(r["dst"])
OUT.parent.mkdir(parents=True, exist_ok=True)
json.dump(refs, open(OUT, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
kinds = Counter(r["kind"] for r in refs)
bad = [r for r in refs if r["ok"] is False]
odd = [r for r in refs if r.get("how")]
print(f"{len(refs)} references {dict(kinds)}; {len(bad)} do not resolve; {len(odd)} resolve only by a looser reading -> {OUT}")
for r in bad:
    print(f"  NOT FOUND  {r['src_act']} {r['src']}{r['src_path']} -> {r['dst_act']} {r['dst']}{r['dst_path']} | {r['raw'][:110]}")
for r in odd:
    print(f"  {r['how']:<10} {r['src_act']} {r['src']}{r['src_path']} -> {r['dst_act']} {r['dst']}{r['dst_path']} | {r['raw'][:110]}")
print("by act:", dict(Counter((r["src_act"], r["dst_act"]) for r in refs if r["kind"] in ("internal", "cross"))))
print("external:", Counter(r["external"] for r in refs if r["kind"] == "external").most_common(14))
