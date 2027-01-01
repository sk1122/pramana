"""Parse an Act of Parliament as printed in the Gazette of India (Extraordinary, Part II Section 1) into chapters,
sections and subdivisions. One parser for the Gazette's layout, whatever the Act.

    pdftotext -bbox-layout src/bns/250883.pdf src/bns/bns.bbox.html
    python3 tools/parse_gazette.py src/bns/bns.bbox.html build/acts/bns.json --id bns \
        --title "Bharatiya Nyaya Sanhita, 2023" --no "45 of 2023" --gazette CG-DL-E-25122023-250883

The body ends at the first Schedule or at the signature block. Schedules are not parsed yet.

The Gazette sets the body in a column at x ~115-480 and the marginal headings (and citations of other Acts, such as
"10 of 1897.") outside it, on the left of odd pages and the right of even ones. Words are split into body and margin by
position; margin words are joined into notes and attached to the section that starts nearest below/at them.
"""
import html, json, re, sys
from pathlib import Path

import argparse
ap = argparse.ArgumentParser()
ap.add_argument("src"); ap.add_argument("out")
ap.add_argument("--id", required=True); ap.add_argument("--title", required=True)
ap.add_argument("--no", required=True); ap.add_argument("--gazette", required=True)
ARGS = ap.parse_args()
SRC, OUT = Path(ARGS.src), Path(ARGS.out)
BODY_MIN, BODY_MAX = 112, 482
HEADER_Y, FOOTER_Y = 80, 800

page_re = re.compile(r'<page width="[\d.]+" height="[\d.]+">(.*?)</page>', re.S)
line_re = re.compile(r'<line xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="([\d.]+)">(.*?)</line>', re.S)
word_re = re.compile(r'<word xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="([\d.]+)">([^<]*)</word>')

raw = SRC.read_text(encoding="utf-8")
pages = page_re.findall(raw)

body = []      # (page, y, x, text)
margin = []    # (page, y, text)
for pi, pg in enumerate(pages):
    for lx0, ly0, lx1, ly1, inner in line_re.findall(pg):
        ws = [(float(a), float(b), float(c), html.unescape(t)) for a, b, c, d, t in word_re.findall(inner)]
        if not ws or float(ly0) < HEADER_Y or float(ly0) > FOOTER_Y:
            continue
        bw = [w for w in ws if BODY_MIN <= w[0] <= BODY_MAX]
        mw = [w for w in ws if not (BODY_MIN <= w[0] <= BODY_MAX)]
        if bw:
            body.append((pi, float(ly0), bw[0][0], " ".join(w[3] for w in bw)))
        if mw:
            margin.append((pi, float(ly0), " ".join(w[3] for w in mw)))

# pdftotext gives lines block by block; restore top-to-bottom order on each page.
body.sort(key=lambda b: (b[0], round(b[1]), b[2]))
margin.sort(key=lambda m: (m[0], round(m[1])))

# Skip the Gazette front matter: the body begins at "CHAPTER I".
start = next(i for i, b in enumerate(body) if b[3].strip() == "CHAPTER I")
body = body[start:]
first_page = body[0][0]
margin = [m for m in margin if (m[0], m[1]) >= (body[0][0], body[0][1])]

# Drop the Gazette's running rule lines and the trailing signature block.
body = [b for b in body if not re.fullmatch(r"[_\s]+", b[3])]
# The body ends at the first Schedule, or at the rule and signature that close the Act.
end = next((i for i, b in enumerate(body) if re.match(r"^—+\s*$|^THE (?:FIRST )?SCHEDULE\b|^[A-Z][A-Z .]+,\s*$", b[3].strip())), len(body))
body = body[:end]
last = (body[-1][0], body[-1][1] + 40)
margin = [m for m in margin if (m[0], m[1]) <= last]

ROMAN = ("I II III IV V VI VII VIII IX X XI XII XIII XIV XV XVI XVII XVIII XIX XX XXI XXII XXIII XXIV XXV XXVI XXVII "
         "XXVIII XXIX XXX XXXI XXXII XXXIII XXXIV XXXV XXXVI XXXVII XXXVIII XXXIX").split()
GROUP = re.compile(r"^(?:Of [a-z].*(?:[^.]|etc\.)|[A-Z] ?\. ?—.+)$")
sec_start = re.compile(r"^(\d{1,3})\.\s*(?=[A-Z(“\"])")

chapters, sections = [], []
cur_ch, cur_sub, cur = None, None, None
expect_ch_title = False
for pi, y, x, t in body:
    s = t.strip()
    m_ch = re.fullmatch(r"CHAPTER ([IVXL]+)", s)
    if m_ch:
        cur_ch = {"num": m_ch.group(1), "title": "", "sections": []}
        chapters.append(cur_ch)
        expect_ch_title, cur_sub = True, None
        continue
    if expect_ch_title:
        if s.isupper() or s.startswith("OF ") or s in ("PRELIMINARY", "GENERAL EXCEPTIONS", "REPEAL AND SAVINGS"):
            s = re.sub(r"^O F ", "OF ", s)                       # small capitals split by pdftotext
            s = re.sub(r"(?<![A-Z])([A-Z]) (?=[A-Z]{2})", r"\1", s).replace(" ,", ",").replace(" - ", "-")
            cur_ch["title"] = (cur_ch["title"] + " " + s).strip()
            continue
        expect_ch_title = False
    m = sec_start.match(s)
    if m and int(m.group(1)) == len(sections) + 1:
        cur = {"num": int(m.group(1)), "chapter": cur_ch["num"], "group": cur_sub, "page": pi - first_page,
               "y": y, "lines": [s[m.end():]], "heading": "", "margin": []}
        sections.append(cur)
        cur_ch["sections"].append(cur["num"])
        continue
    # A short centred line between sections is a group heading: "Of theft", "Of causing miscarriage, etc.",
    # "B.—Warrant of arrest" ("Illustrations." excluded). BNS Chapter IV opens with one in small letters, "of abetment".
    if 150 < x and len(s) < 80 and (GROUP.match(s) or (s.startswith("of ") and not cur_ch["sections"])):
        cur_sub = s
        continue
    if cur is not None:
        cur["lines"].append(s)

# Attach margin notes: each margin line goes to the last section starting at or above it (same page, with a little
# slack because the heading is set level with the section number).
pos = [(sec["page"] + first_page, sec["y"], sec) for sec in sections]
for pi, y, t in margin:
    owner = None
    for p, sy, sec in pos:
        if (p, sy - 4) <= (pi, y):
            owner = sec
        else:
            break
    if owner is not None:
        owner["margin"].append((pi, y, t))

act_cite = re.compile(r"^\d+ of \d{4}\.?$")
for sec in sections:
    notes = sec.pop("margin")
    head, cites = [], []
    for pi, y, t in notes:
        t = t.strip()
        if act_cite.match(t):
            cites.append(t.rstrip("."))
        else:
            head.append(t)
    sec["heading"] = re.sub(r"\s+", " ", " ".join(head)).strip()
    sec["acts_in_margin"] = cites
    del sec["y"]


def join(lines):
    out = ""
    for l in lines:
        if out.endswith("-") and not out.endswith(" -") and l[:1].islower():
            out = out[:-1] + l
        else:
            out = (out + " " + l) if out else l
    return re.sub(r"\s+", " ", out).strip()


# Subdivisions. Each body line that opens with a marker starts a new unit; the rest continue it.
# Levels: N = numbered "(1)", A = lettered "(a)", R = roman "(i)". A marker is placed by asking which open run it
# continues ((16) -> (17), (h) -> (i)); failing that it opens a new run one level below the current unit.
# A marker followed by ",", "(", "and (", "of section" ... is running text broken across lines, not a marker.
MARK = re.compile(r"^\((\d+[A-Z]?|[a-z]{1,4})\)(?=\s|$)")
TAIL_TEXT = re.compile(r"^\((?:\d+[A-Z]?|[a-z]{1,4})\)\s*(?:,|(?:and|or|to)\s+\(|of\s+(?:section|sub-section|clause|sub-clause)\b)")
DOUBLE = re.compile(r"^(\((?:\d+[A-Z]?|[a-z]{1,4})\))\s+(?=\((?:\d+[A-Z]?|[a-z]{1,4})\)\s+[^\s,(])")
EXPL = re.compile(r"^Explanation\s*(\d*)\s*\.?\s*[—–-]+\s*")
EXC = re.compile(r"^Exception\s*(\d*)\s*\.?\s*[—–-]+\s*")
ILL = re.compile(r"^Illustrations?\s*\.?$")
PROV = re.compile(r"^Provided\b")
ROMAN = ["i", "ii", "iii", "iv", "v", "vi", "vii", "viii", "ix", "x", "xi", "xii", "xiii", "xiv", "xv", "xvi", "xvii",
         "xviii", "xix", "xx"]


def nxt(level, label):
    if level == "N":
        return str(int(re.match(r"\d+", label).group()) + 1)
    if level == "A":
        return chr(ord(label[0]) + 1) if len(label) == 1 else None
    if level == "R":
        i = ROMAN.index(label) if label in ROMAN else -1
        return ROMAN[i + 1] if 0 <= i < len(ROMAN) - 1 else None


def first(level):
    return {"N": "1", "A": "a", "R": "i"}[level]


def candidates(label):
    if label[0].isdigit():
        return ["N"]
    c = []
    if len(label) == 1:
        c.append("A")
    if label in ROMAN:
        c.append("R")
    if not c:
        c.append("A")      # (aa), (ab) ... lettered clauses past z
    return c


for sec in sections:
    stack = []           # [(level, label)] of the current numbered path
    ctx = ""             # "/expl1", "/exc1", "/proviso" ... the non-numbered unit we are inside, if any
    ctx_depth = 0        # stack depth at which ctx was opened
    in_ill = False
    units = []           # [path, kind, label, lines]
    prov_count = {}
    saved = None

    def path():
        return "".join(f"({l})" for _, l in stack)

    lines = []
    for l in sec["lines"]:
        md = DOUBLE.match(l)
        if md:                       # "(6) (a) The imprisonment ..." opens two units
            lines += [md.group(1), l[md.end():]]
        else:
            lines.append(l)
    for l in lines:
        m_e, m_x = EXPL.match(l), EXC.match(l)
        if m_e or m_x:
            m = m_e or m_x
            in_ill = False
            if m_e and not m.group(1) and ctx.startswith("/exc") and "/expl" not in ctx:
                # "Exception 4.— ... Explanation.— ..." : the Explanation is the Exception's own
                ctx = ctx + "/expl"
                del stack[ctx_depth:]
                units.append([path() + ctx, "explanation", "1", [l[m.end():]]])
                continue
            # An Explanation after numbered clauses belongs to the unit it follows at the lowest open level that is
            # a sub-section or definition (level N); one at the top attaches to the section.
            saved = stack[:]          # numbering may resume after the Explanation: (h) Explanation (i) ...
            while stack and stack[-1][0] != "N":
                stack.pop()
            kind = "explanation" if m_e else "exception"
            ctx = ("/expl" if m_e else "/exc") + (m.group(1) or "1")
            ctx_depth = len(stack)
            units.append([path() + ctx, kind, m.group(1) or "1", [l[m.end():]]])
            continue
        if ILL.match(l):
            in_ill = True
            if ctx:
                del stack[ctx_depth:]     # the clauses of a proviso or Explanation have ended
            continue
        if PROV.match(l):
            in_ill = False
            if ctx:
                del stack[ctx_depth:]     # the clauses of a proviso or Explanation have ended
            # A second proviso stands beside the first, not inside it: (1)/proviso, (1)/proviso#2
            base = path() + re.sub(r"/proviso(#\d+)?$", "", ctx)
            k = base + "/proviso"
            prov_count[k] = prov_count.get(k, 0) + 1
            units.append([k + (f"#{prov_count[k]}" if prov_count[k] > 1 else ""), "proviso", "", [l]])
            # clauses that follow a proviso are the proviso's: 78(1)/proviso(i)
            ctx = k[len(path()):] + (f"#{prov_count[k]}" if prov_count[k] > 1 else "")
            ctx_depth = len(stack)
            continue
        m = MARK.match(l)
        if m and not TAIL_TEXT.match(l):
            label = m.group(1)
            rest = l[m.end():].strip()
            if in_ill:
                # Numbering of the section itself resumes after its illustrations: (8) ... Illustrations ... (9)
                # ... or a lettered run resumes, unless the label simply continues the illustrations' own run
                resumes = any(lv in candidates(label) and nxt(lv, lb) == label for lv, lb in stack + (saved or []))
                last_ill = next((u[2] for u in reversed(units) if u[1] == "illustration"), None)
                continues_ill = last_ill is not None and any(nxt(lv, last_ill) == label for lv in candidates(last_ill)
                                                             if lv != "N" or last_ill.isdigit())
                if resumes and (label[0].isdigit() or not continues_ill):
                    in_ill = False
            if in_ill:
                units.append([path() + (ctx if len(stack) == ctx_depth else "") + f"/ill({label})", "illustration",
                              label, [rest]])
                continue
            cands = candidates(label)
            placed = False
            # 1. continue an open run, innermost first
            for depth in range(len(stack) - 1, -1, -1):
                lv, lb = stack[depth]
                if lv in cands and nxt(lv, lb) == label:
                    del stack[depth:]
                    stack.append((lv, label))
                    placed = True
                    break
            # 1b. continue a run the last Explanation interrupted
            if not placed and saved:
                for depth in range(len(saved) - 1, len(stack) - 1, -1):
                    lv, lb = saved[depth]
                    if lv in cands and nxt(lv, lb) == label:
                        stack[:] = saved[:depth] + [(lv, label)]
                        ctx, saved, placed = "", None, True
                        break
            # 2. open a new run below the current unit
            if not placed:
                for lv in cands:
                    if label == first(lv) and all(s[0] != lv for s in (stack[ctx_depth:] if ctx else stack)):
                        stack.append((lv, label))
                        placed = True
                        break
            # 3. a new run of a level already open further up (rare drafting); start it below the current unit
            if not placed:
                stack.append((cands[0], label))
            if ctx and len(stack) <= ctx_depth:
                ctx = ""
            kind = {"N": "subsection", "A": "clause", "R": "subclause"}[stack[-1][0]]
            p = path()
            if ctx and len(stack) > ctx_depth:
                # clauses of an Explanation: 2(28)/expl1(a)
                base = "".join(f"({x})" for _, x in stack[:ctx_depth])
                p = base + ctx + "".join(f"({x})" for _, x in stack[ctx_depth:])
            units.append([p, kind, label, [rest]])
            continue
        if units:
            units[-1][3].append(l)
        else:
            units.append(["", "body", "", [l]])
    # In section 2 the numbered units are definitions; elsewhere a top-level numbered unit is a sub-section.
    subs, seen = [], {}
    for p, kind, label, ls in units:
        if sec["heading"].rstrip(".").lower() in ("definitions", "interpretation") and kind in ("subsection", "clause") \
                and re.match(r'^["“]', join(ls)) and "/" not in p:
            kind = "definition"
        if p in seen:
            seen[p] += 1
            p = f"{p}#{seen[p]}"
        else:
            seen[p] = 1
        subs.append({"path": p, "kind": kind, "label": label, "text": join(ls)})
    sec["text"] = join(lines)
    sec["subs"] = subs
    del sec["lines"]

OUT.parent.mkdir(parents=True, exist_ok=True)
json.dump({"id": ARGS.id, "act": ARGS.title, "act_no": ARGS.no,
           "source": f"Gazette of India, Extraordinary, Part II Section 1 ({ARGS.gazette})",
           "chapters": [{"num": c["num"], "title": c["title"], "sections": c["sections"]} for c in chapters],
           "sections": sections}, open(OUT, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print(f"{len(chapters)} chapters, {len(sections)} sections, {sum(len(s['subs']) for s in sections)} subdivisions -> {OUT}")
missing = [s["num"] for s in sections if not s["heading"]]
print("sections without marginal heading:", missing[:40], len(missing))
