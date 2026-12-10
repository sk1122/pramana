"""Load every central Act in lexifina/india-law (one Markdown file per section) into the Act JSON that refs.py and
check.py read: {id, act, act_no, source, chapters, sections[{num, heading, text, subs[{path, kind, label, text}]}]}.

    python3 tools/load_corpus.py src/india-law/central/acts build/corpus

Section numbers are strings ("10A"). Subdivision paths follow the Gazette parser: "(1)", "(1)(a)", "(1)(a)(i)",
"(1)/proviso", "(1)/proviso#2(a)", "(2)/expl1", "/ill(a)". A path that repeats in a section gets "#k".

Skipped: the three Bharatiya Acts (the Gazette texts in build/acts are used instead), footnotes ("Notes in the
official text"), State amendments, and India Code's insertion markers ("2[", "]").
"""
import json, re, sys
from pathlib import Path

SRC, OUT = (Path(sys.argv[1]), Path(sys.argv[2])) if __name__ == "__main__" else (None, None)
SKIP = re.compile(r"^bharatiya-(nyaya|nagarik|sakshya)")
ROMAN = ["i", "ii", "iii", "iv", "v", "vi", "vii", "viii", "ix", "x", "xi", "xii", "xiii", "xiv", "xv", "xvi", "xvii",
         "xviii", "xix", "xx", "xxi", "xxii", "xxiii", "xxiv", "xxv", "xxvi", "xxvii", "xxviii", "xxix", "xxx",
         "xxxi", "xxxii", "xxxiii", "xxxiv", "xxxv", "xxxvi", "xxxvii", "xxxviii", "xxxix", "xl"]
RANK = {"N": 0, "A": 1, "R": 2, "U": 3, "a": 3}       # "a": letters nested under a roman unit
DES = re.compile(r"\((\d{1,3}[A-Z]{0,3}|[a-z]{1,4}|[A-Z]{1,2})\)(?!\s*,|\s*;\s*”|\s+(?:and|or|to)\s+\(|\s+of\s+(?:paragraph|sub-paragraph|clause|section|sub-section|article|rule)\b)\s*")   # not "(d), (e) and (f) of ..."
MARK = re.compile(r"\d{0,2}\*+[ \t]*|\d{0,2}\[|\]")
ROMAN_WORD = {"I": 1, "II": 2, "III": 3, "IV": 4, "V": 5, "VI": 6, "VII": 7, "VIII": 8, "IX": 9, "X": 10}


def letter_next(l):
    """'a'->'b', 'z'->'za', 'zz'->'zza', 'zza'->'zzb'."""
    if not l:
        return "a"
    return l + "a" if l[-1] == "z" else l[:-1] + chr(ord(l[-1]) + 1)


def clean(t):
    t = MARK.sub("", t)
    return re.sub(r"[ \t]+", " ", t).strip()


def parse_section(num, heading, body):
    """Split a section's words into subdivisions with paths."""
    body = MARK.sub("", body).strip()
    # "10A. Heading.—(1) Words" -> "(1) Words"
    body = re.sub(rf"^{re.escape(num)}\s*\.\s*", "", body)
    h = re.sub(r"\s+", " ", heading.rstrip(". "))
    body = re.sub(r"^[ \t]+", "", re.sub(r"(?<=\S)[ \t]{2,}", " ", body), flags=re.M)
    if h and body.lower().startswith(h.lower()):
        body = re.sub(r"^\s*\.?\s*(?:[-—–―‒]{1,2}|:)\s*", "", body[len(h):])
    # a unit run into the line before it (often one inserted by amendment: "... Government.] 5[(1A) Notwithstanding")
    body = re.sub(r"(?<=[.:;—–―])[ \t]*(?=\(\d{1,3}[A-Z]{0,3}\)\s+[A-Z\"“‘'])", "\n", body)
    body = re.sub(r"(?<=[:;—–―])[ \t]*(?=\([a-z]{1,4}\)\s+\S)", "\n", body)
    lines = [clean(l) for l in body.split("\n")]
    lines = [l for l in lines if l and not re.fullmatch(r"[*.\s]+", l)]
    # "(l)" or "(I)" printed for "(1)" at the head of a section whose next unit is "(2)"
    heads = [re.match(r"\((\w+)\)", l).group(1) if re.match(r"\((\w+)\)", l) else None for l in lines]
    if "1" not in heads and "2" in heads:
        k = heads.index("2")
        for j in range(k):
            if heads[j] in ("l", "I"):
                lines[j] = "(1)" + lines[j][3:]
                break
    subs, seen = [], {}
    stack = []                      # [(kind, label)]
    last = {}                       # (parent path, kind) -> last label at that level
    ctx = ""                        # "/explN" or "/proviso..." context below the current numbered unit
    n_prov, n_expl = {}, {}
    outside = {}                    # sub-section path -> last clause letter seen outside any proviso/Explanation

    def base():
        """Path of the numbered unit (sub-section) currently open."""
        return "".join(f"({l})" for k, l in stack if k == "N")

    def path_now():
        b = "".join(f"({l})" for k, l in stack if k == "N")
        rest = "".join(f"({l})" for k, l in stack if k != "N")
        return b + ctx + rest

    def emit(kind, label, text):
        p = path_now() if kind not in ("explanation", "proviso", "illustration", "exception") else label
        seen[p] = seen.get(p, 0) + 1
        if seen[p] > 1:
            p = f"{p}#{seen[p]}"
        subs.append({"path": p, "kind": kind, "label": label if kind not in ("proviso", "explanation") else "",
                     "text": text})

    for li, line in enumerate(lines):
        m = re.match(r"^(Provided|Explanation|Illustrations?|Exception)\b\s*([IVX]+|\d+)?\s*\.?\s*[-—–―‒:]*\s*", line)
        if m and m.group(1) == "Provided":
            # a proviso to the innermost unit that is open, except clauses: provisos hang on the sub-section
            stack[:] = [x for x in stack if x[0] == "N"]
            b = base()
            n_prov[b] = n_prov.get(b, 0) + 1
            ctx = "/proviso" + (f"#{n_prov[b]}" if n_prov[b] > 1 else "")
            emit("proviso", b + ctx, line)
            continue
        if m and m.group(1) == "Explanation":
            stack[:] = [x for x in stack if x[0] == "N"]
            b = base()
            k = m.group(2)
            n_expl[b] = (ROMAN_WORD.get(k) or int(k)) if k and (k in ROMAN_WORD or k.isdigit()) else n_expl.get(b, 0) + 1
            ctx = f"/expl{n_expl[b]}"
            emit("explanation", b + ctx, line[m.end():])
            continue
        if m and m.group(1).startswith("Illustration"):
            stack[:] = [x for x in stack if x[0] == "N"]
            ctx = "/ill"
            continue
        if m and m.group(1) == "Exception":
            stack[:] = []
            ctx = ""
            emit("exception", f"/exc{m.group(2) or 1}", line[m.end():])
            continue
        # leading designators: "(2) (a) words" opens (2) then (a)
        pos, opened = 0, []
        while True:
            d = DES.match(line, pos)
            if not d:
                break
            opened.append(d.group(1))
            pos = d.end()
        if not opened:
            if subs:
                subs[-1]["text"] += " " + line
            else:
                emit("body", "", line)
            continue
        text = line[pos:]
        for i, lab in enumerate(opened):
            if re.fullmatch(r"\d+[A-Z]*", lab):
                kind = "N"
            elif lab.isupper():
                kind = "U"
            else:
                par = path_now_parent = None
                # roman or letter? continue whichever run the label extends; else (i), (ii) are roman
                open_kinds = [k for k, _ in stack]
                lastR = next((l for k, l in reversed(stack) if k == "R"), None)
                lastA = next((l for k, l in reversed(stack) if k == "A"), None)
                outer = outside.get(base())
                if ctx and ctx != "/ill" and outer and lab == letter_next(outer) and not (lastA and lab == letter_next(lastA)):
                    # "(i) ... Provided that ... (j)": a clause that continues the run before the proviso or
                    # Explanation belongs to the sub-section again
                    ctx = ""
                    stack[:] = [x for x in stack if x[0] == "N"]
                    kind = "A"
                elif lastR and lab in ROMAN and ROMAN.index(lab) == ROMAN.index(lastR) + 1 if lastR in ROMAN else False:
                    kind = "R"
                elif (lasta := next((l for k, l in reversed(stack) if k == "a"), None)) and lab == letter_next(lasta):
                    kind = "a"
                elif lab == "a" and (lasta or stack and stack[-1][0] == "R" and "A" not in open_kinds):
                    # also "(a), (b), (c), (a)": a repeated label stays at its level (path gets "#2")
                    kind = "a"              # "(iii) in sub-paragraph (4)— / (a) for the words ..."
                elif lastA and lab == letter_next(lastA):
                    kind = "A"
                elif lab in ROMAN and (lab == "i" or "A" in open_kinds):
                    kind = "R"
                else:
                    kind = "A"
            if kind == "N":
                stack[:] = []
                ctx = ""
            else:
                while stack and RANK[stack[-1][0]] >= RANK[kind]:
                    stack.pop()
            stack.append((kind, lab))
            if kind == "A" and not ctx and [k for k, _ in stack] in (["A"], ["N", "A"]):
                outside[base()] = lab
            k2 = {"N": "subsection", "A": "clause", "R": "subclause", "U": "subclause", "a": "subclause"}[kind]
            if ctx == "/ill":
                k2 = "illustration"
            if i == len(opened) - 1:
                emit(k2, lab, text)
            else:
                emit(k2, lab, "")
    if not subs:
        subs.append({"path": "", "kind": "body", "label": "", "text": ""})
    return subs


def load(d):
    readme = (d / "README.md").read_text(encoding="utf-8")
    title = re.sub(r"\s*\((?:Act|Regulation|Ordinance)\b[^)]*\)\s*$", "",
                   re.sub(r"^#\s*(?:The\s+)?", "", readme.split("\n", 1)[0])).strip()
    no = re.search(r"\bAct (\d+ of \d{4})", readme)
    chapters = []
    for f in sorted(d.glob("chapter-*.md")):
        h = f.read_text(encoding="utf-8").split("\n", 1)[0]
        m = re.match(r"#\s*Chapter\s+([IVXLC]+[A-Z]{0,3})\b\.?\s*(.*)", h)
        if m:
            chapters.append({"num": m.group(1), "title": m.group(2).strip(), "sections": []})
    sections = []
    for f in sorted(d.glob("sec-*.md")):
        t = f.read_text(encoding="utf-8")
        head, _, body = t.partition("\n")
        m = re.match(r"#\s*Section\s+(\d+[A-Z]*)\.?\s*(.*)", head)
        if not m:
            continue
        num, heading = m.group(1), m.group(2).strip()
        body = body.split("\nNotes in the official text")[0]
        body = re.split(r"\n\s*(?:\d+\[)?STATE AMENDMENTS?\b", body, flags=re.I)[0]
        omitted = bool(re.fullmatch(r"\s*\[?\s*(?:Omitted|Repealed)\b.*", heading, re.I | re.S)) or \
            bool(re.match(rf"^\s*{re.escape(num)}\.\s*\[?\s*(?:Omitted|Repealed)\b", body.strip(), re.I))
        subs = parse_section(num, heading, body)
        sections.append({"num": num, "chapter": None, "heading": heading, "omitted": omitted,
                         "text": " ".join(x["text"] for x in subs), "subs": subs})
    return {"id": d.name, "act": title, "act_no": no.group(1) if no else "", "source": f"lexifina/india-law {d.name}",
            "chapters": chapters, "sections": sections}


if __name__ == "__main__":
    OUT.mkdir(parents=True, exist_ok=True)
    n_acts = n_secs = n_subs = 0
    for d in sorted(p for p in SRC.iterdir() if p.is_dir() and not SKIP.match(p.name)):
        a = load(d)
        json.dump(a, open(OUT / f"{d.name}.json", "w", encoding="utf-8"), ensure_ascii=False)
        n_acts += 1
        n_secs += len(a["sections"])
        n_subs += sum(len(s["subs"]) for s in a["sections"])
    print(f"{n_acts} Acts, {n_secs} sections, {n_subs} subdivisions -> {OUT}")
