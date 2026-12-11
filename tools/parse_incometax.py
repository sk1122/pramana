"""Parse the Income-tax Acts into the Act JSON of build/corpus-official/*.json.

    pdftotext -bbox-layout sources/incometax/income-tax-act-2025-gazette-265620.pdf build/incometax/ita2025.bbox.html
    python3 tools/parse_incometax.py            # writes build/incometax/income-tax-act-2025.json

Income-tax Act, 2025 (30 of 2025): the Gazette of India, Extraordinary, Part II Section 1, CG-DL-E-22082025-265620
(21 August 2025), as enacted. Section headings are the Gazette's marginal notes. The body ends at Schedule I; the
Schedules are not parsed.

Income-tax Act, 1961 (43 of 1961): no consolidated official text could be fetched (incometaxindia.gov.in refuses
automated requests; India Code holds only the 1961 Gazette print). When a consolidated text is placed in
sources/incometax/, a reader for it belongs here; until then nothing is written for 1961.

Layout. The Gazette sets the body in one column and the marginal headings (and citations such as "43 of 1961.")
outside it, left on even pages and right on odd ones. The column's position changes from page to page (the Act's
pages and the Bill's reused pages are offset differently), so the column is found on each page: its right edge is
the commonest right end of long lines, its left edge the leftmost start of a line that runs to the right edge.
Words wholly outside the column are margin. The subdivision reader is the one in tools/parse_gazette.py.

Known limit: Tables inside sections (for example sections 19, 123 and 393) are read line by line across their
columns. Their words are all there, but a cell that wraps onto several lines is interleaved with its neighbours.
"""
import collections, html, json, os, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
HEADER_Y, FOOTER_Y = 60, 805

page_re = re.compile(r'<page width="[\d.]+" height="[\d.]+">(.*?)</page>', re.S)
line_re = re.compile(r'<line xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="([\d.]+)">(.*?)</line>', re.S)
word_re = re.compile(r'<word xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="([\d.]+)">([^<]*)</word>')


def read_layout(bbox_path):
    """-> body [(page, y, x, words)], margin [(page, y, text)]; words are [(x0, x1, text)]."""
    pages = page_re.findall(Path(bbox_path).read_text(encoding="utf-8"))
    body, margin = [], []
    for pi, pg in enumerate(pages):
        lines = []
        for lx0, ly0, lx1, ly1, inner in line_re.findall(pg):
            y = float(ly0)
            if y < HEADER_Y or y > FOOTER_Y:
                continue
            ws = [(float(a), float(c), html.unescape(t)) for a, b, c, d, t in word_re.findall(inner)]
            if ws:
                lines.append((y, ws))
        if not lines:
            continue
        ends = [round(ws[-1][1]) for y, ws in lines if ws[-1][1] - ws[0][0] > 200]
        # the right edge: the farthest line end shared by three long lines (a narrower table may be commoner)
        common = [e for e, n in collections.Counter(ends).items() if n >= 3]
        right = max(common) if common else (collections.Counter(ends).most_common(1)[0][0] if ends else 480)
        full = [ws[0][0] for y, ws in lines if abs(ws[-1][1] - right) <= 4 and ws[-1][1] - ws[0][0] > 200]
        left = min(full) if full else 120
        lo = min(left - 6, 118)
        pm = []                                  # this page's margin lines: (side, x, y, text)
        for y, ws in lines:
            # a whole line outside the column is margin when it is narrow (a note), not a wide table cell run
            if ws[-1][1] <= lo:
                pm.append(("L", ws[0][0], y, " ".join(w[2] for w in ws)))
                continue
            if ws[0][0] >= right + 6 and ws[-1][1] - ws[0][0] <= 95:
                pm.append(("R", ws[0][0], y, " ".join(w[2] for w in ws)))
                continue
            # a note merged into a body line: split it off at a wide gap outside the column
            i, j = 0, len(ws)
            while i < j - 1 and ws[i][1] <= lo and ws[i + 1][0] - ws[i][1] > 12:
                i += 1
            for k in range(i + 1, j):
                if ws[k][0] >= right + 6 and ws[k][0] - ws[k - 1][1] > 12:
                    j = k
                    break
            body.append((pi, y, ws[i][0], ws[i:j], left))
            if i:
                pm.append(("L", ws[0][0], y, " ".join(w[2] for w in ws[:i])))
            if j < len(ws):
                pm.append(("R", ws[j][0], y, " ".join(w[2] for w in ws[j:])))
        # The notes are on one side of a page and set flush on one edge; anything else outside the column (a
        # table's outer column, a stray mark) is not a note.
        cite = re.compile(r"^\d+ of \d{4}\.?$")
        notes = [m for m in pm if not cite.match(m[3].strip())]
        if notes:
            flush = collections.Counter((m[0], round(m[1])) for m in notes)
            (side, xs), _ = flush.most_common(1)[0]
            margin += [(pi, y, t) for sd, x, y, t in notes if sd == side and abs(x - xs) <= 4]
    body.sort(key=lambda b: (b[0], round(b[1]), b[2]))
    margin.sort(key=lambda m: (m[0], round(m[1])))
    return body, margin


# ---- subdivisions (as tools/parse_gazette.py) ----
MARK = re.compile(r"^\((\d+[A-Z]?|[a-z]{1,4})\)(?=\s|$)")
TAIL_TEXT = re.compile(r"^\((?:\d+[A-Z]?|[a-z]{1,4})\)\s*(?:,|(?:and|or|to)\s+\(|of\s+(?:section|sub-section|clause|sub-clause)\b)")
DOUBLE = re.compile(r"^(\((?:\d+[A-Z]?|[a-z]{1,4})\))\s*(?=\((?:\d+[A-Z]?|[a-z]{1,4})\)\s+[^\s,(])")
EXPL = re.compile(r"^Explanation\s*(\d*)\s*\.?\s*[—–-]+\s*")
EXC = re.compile(r"^Exception\s*(\d*)\s*\.?\s*[—–-]+\s*")
ILL = re.compile(r"^Illustrations?\s*\.?$")
PROV = re.compile(r"^Provided\b")
ROMAN = ["i", "ii", "iii", "iv", "v", "vi", "vii", "viii", "ix", "x", "xi", "xii", "xiii", "xiv", "xv", "xvi", "xvii",
         "xviii", "xix", "xx", "xxi", "xxii", "xxiii", "xxiv", "xxv"]


def join(lines):
    out = ""
    for l in lines:
        if re.search(r"\w-$", out):           # the Gazette breaks lines only at real hyphens ("Income-|tax")
            out = out + l
        else:
            out = (out + " " + l) if out else l
    return re.sub(r"\s+", " ", out).strip()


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
        c.append("A")
    return c


def subdivide(heading, raw_lines):
    stack, ctx, ctx_depth, in_ill, units, prov_count, saved = [], "", 0, False, [], {}, None

    def path():
        return "".join(f"({l})" for _, l in stack)

    lines = []
    for l in raw_lines:
        md = DOUBLE.match(l)
        if md:
            lines += [md.group(1), l[md.end():]]
        else:
            lines.append(l)
    for l in lines:
        m_e, m_x = EXPL.match(l), EXC.match(l)
        if m_e or m_x:
            m = m_e or m_x
            in_ill = False
            saved = stack[:]
            while stack and stack[-1][0] != "N":
                stack.pop()
            kind = "explanation" if m_e else "exception"
            ctx = ("/expl" if m_e else "/exc") + (m.group(1) or "1")
            ctx_depth = len(stack)
            units.append([path() + ctx, kind, m.group(1) or "1", [l[m.end():]]])
            continue
        if ILL.match(l):
            in_ill = True
            continue
        if PROV.match(l):
            in_ill = False
            base = path() + (ctx if ctx and len(stack) == ctx_depth else "")
            k = base + "/proviso"
            prov_count[k] = prov_count.get(k, 0) + 1
            units.append([k + (f"#{prov_count[k]}" if prov_count[k] > 1 else ""), "proviso", "", [l]])
            ctx = k[len(path()):] + (f"#{prov_count[k]}" if prov_count[k] > 1 else "")
            ctx_depth = len(stack)
            continue
        m = MARK.match(l)
        if m and not TAIL_TEXT.match(l):
            label = m.group(1)
            rest = l[m.end():].strip()
            if in_ill:
                units.append([path() + f"/ill({label})", "illustration", label, [rest]])
                continue
            cands = candidates(label)
            placed = False
            for depth in range(len(stack) - 1, -1, -1):
                lv, lb = stack[depth]
                if lv in cands and nxt(lv, lb) == label:
                    del stack[depth:]
                    stack.append((lv, label))
                    placed = True
                    break
            if not placed and saved:
                for depth in range(len(saved) - 1, len(stack) - 1, -1):
                    lv, lb = saved[depth]
                    if lv in cands and nxt(lv, lb) == label:
                        stack[:] = saved[:depth] + [(lv, label)]
                        ctx, saved, placed = "", None, True
                        break
            if not placed:
                for lv in cands:
                    if label == first(lv) and all(s[0] != lv for s in (stack[ctx_depth:] if ctx else stack)):
                        stack.append((lv, label))
                        placed = True
                        break
            if not placed:
                stack.append((cands[0], label))
            if ctx and len(stack) <= ctx_depth:
                ctx = ""
            kind = {"N": "subsection", "A": "clause", "R": "subclause"}[stack[-1][0]]
            p = path()
            if ctx and len(stack) > ctx_depth:
                base = "".join(f"({x})" for _, x in stack[:ctx_depth])
                p = base + ctx + "".join(f"({x})" for _, x in stack[ctx_depth:])
            units.append([p, kind, label, [rest]])
            continue
        if units:
            units[-1][3].append(l)
        else:
            units.append(["", "body", "", [l]])
    subs, seen = [], {}
    for p, kind, label, ls in units:
        if heading.rstrip(".").lower() in ("definitions", "interpretation") and kind in ("subsection", "clause") \
                and re.match(r'^["“]', join(ls)) and "/" not in p:
            kind = "definition"
        if p in seen:
            seen[p] += 1
            p = f"{p}#{seen[p]}"
        else:
            seen[p] = 1
        subs.append({"path": p, "kind": kind, "label": label, "text": join(ls)})
    return subs


def parse_gazette_act(bbox_path, act_id, title, act_no, source, last_section):
    body, margin = read_layout(bbox_path)
    start = next(i for i, b in enumerate(body) if " ".join(w[2] for w in b[3]).strip() == "CHAPTER I")
    body = body[start:]
    margin = [m for m in margin if (m[0], m[1]) >= (body[0][0], body[0][1] - 4)]

    mys = collections.defaultdict(list)
    for mp, my, mt in margin:
        if not re.match(r"^\d+ of \d{4}\.?$", mt.strip()):
            mys[mp].append(my)
    chapters, sections = [], []
    cur_ch = cur = group = None
    want = None                       # "chapter" | "group": a heading being read
    sec_start = re.compile(r"^(\d{1,3}[A-Z]{0,3})\.?$")
    for pi, y, x, ws, left in body:
        m0 = re.match(r"^(\d{1,3}\.)([(A-Z“\"].*)$", ws[0][2])
        if m0:                                   # "111.(1)(a)", "150.For" set as one word
            ws = [(ws[0][0], ws[0][0], m0.group(1)), (ws[0][0], ws[0][1], m0.group(2))] + ws[1:]
        s = " ".join(w[2] for w in ws).strip()
        if re.fullmatch(r"[_\s—-]+", s):
            continue
        if re.fullmatch(r"SCHEDULE\s+[IVXL]+", s) and sections and sections[-1]["num"] == str(last_section):
            break
        m_ch = re.fullmatch(r"CHAPTER\s+([IVXL]+(?:-[A-Z])?)", s)
        if m_ch:
            cur_ch = {"num": m_ch.group(1), "title": "", "sections": []}
            chapters.append(cur_ch)
            want, group = "chapter", None
            continue
        m_g = re.match(r"^([A-Z]|\d{1,2})\.\s*[—–]\s*([A-Z]\S*.*)$", s)      # "D.—Special provisions ...", "2.—Executors"
        if m_g and len(s) < 120:
            group, want = f"{m_g.group(1)}.—{m_g.group(2)}", "group"
            continue
        # a section opens with its number as a word of its own, run into the text ("19. (1) The ..."), and set level
        # with a marginal heading (which may start a line lower); a table row ("3.      Firm.") has neither. The
        # Gazette's text layer drops the full stop once ("173 For the purposes"): the number alone is accepted.
        prose = len(ws) > 4 and ws[-1][1] - ws[0][0] > 250 and max(b[0] - a[1] for a, b in zip(ws, ws[1:])) < 16
        if sec_start.match(ws[0][2]) and len(ws) > 1 and ws[1][0] - ws[0][1] < 16 and \
                (ws[0][2].endswith(".") or re.match(r"[A-Z(“]", ws[1][2])) and \
                (prose or any(-30 <= my - y <= 20 for my in mys.get(pi, ()))):
            num = ws[0][2].rstrip(".")
            if num == str(len(sections) + 1):
                want = None
                cur = {"num": num, "chapter": cur_ch["num"] if cur_ch else None, "group": group, "page": pi, "y": y,
                       "lines": [" ".join(w[2] for w in ws[1:])], "margin": []}
                sections.append(cur)
                cur_ch["sections"].append(num)
                continue
        if want == "chapter":
            t = re.sub(r"(?<![A-Z])([A-Z]) (?=[A-Z]{2})", r"\1", s)     # small capitals split by pdftotext
            cur_ch["title"] = (cur_ch["title"] + " " + t).strip()
            continue
        if want == "group":
            group = group + " " + s
            continue
        if cur is not None:
            cur["lines"].append(s)

    # marginal notes: lines less than 14 points apart make one note, which ends at a full stop; a note goes to the section on its page whose
    # first line is nearest to the note's first line (the note may start a little above or below it)
    blocks = []
    for pi, y, t in margin:
        if re.match(r"^\d+ of \d{4}\.?$", t.strip()):
            continue
        if blocks and blocks[-1][0] == pi and y - blocks[-1][2] < 14 and not blocks[-1][3][-1].rstrip().endswith("."):
            blocks[-1][2] = y
            blocks[-1][3].append(t)
        else:
            blocks.append([pi, y, y, [t]])
    for pi, y0, y1, ts in blocks:
        cands = [sec for sec in sections if sec["page"] == pi]
        if not cands:
            continue
        owner = min(cands, key=lambda sec: abs(sec["y"] - y0))
        if -30 <= y0 - owner["y"] <= 20:     # farther off it is a table column set past the body, not a note
            owner["margin"] += ts
    out = []
    for sec in sections:
        notes = [t.strip() for t in sec["margin"] if not re.match(r"^\d+ of \d{4}\.?$", t.strip())]
        heading = re.sub(r"\s+\d+$", "", re.sub(r"^[^A-Za-z“\"]+", "", join(notes))).rstrip(".").strip()
        lines = sec["lines"]
        text = join(lines)
        omitted = bool(re.match(r"^\[?\s*(?:Omitted|Repealed)\b", text))
        out.append({"num": sec["num"], "chapter": sec["chapter"], "heading": heading, "omitted": omitted,
                    "text": text, "subs": subdivide(heading, lines)})
    for c in chapters:
        c["title"] = re.sub(r"\s+", " ", c["title"]).strip().replace(" -", "-").replace(" ,", ",")
    return {"id": act_id, "act": title, "act_no": act_no, "source": source,
            "chapters": [{"num": c["num"], "title": c["title"], "sections": c["sections"]} for c in chapters],
            "sections": out}


def main():
    outdir = ROOT / "build" / "incometax"
    outdir.mkdir(parents=True, exist_ok=True)
    pdf = ROOT / "sources/incometax/income-tax-act-2025-gazette-265620.pdf"
    bbox = outdir / "ita2025.bbox.html"
    if not bbox.exists() or bbox.stat().st_mtime < pdf.stat().st_mtime:
        os.system(f"pdftotext -bbox-layout '{pdf}' '{bbox}'")
    act = parse_gazette_act(bbox, "income-tax-act-2025", "Income-tax Act, 2025", "30 of 2025",
                            "Gazette of India, Extraordinary, Part II Section 1, No. 35, 21 August 2025 "
                            "(CG-DL-E-22082025-265620), as enacted; not amended by the Finance Act, 2026 or "
                            "Ordinance 2 of 2026", 536)
    json.dump(act, open(outdir / "income-tax-act-2025.json", "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    secs = act["sections"]
    print(f"income-tax-act-2025: {len(act['chapters'])} chapters, {len(secs)} sections, "
          f"{sum(len(s['subs']) for s in secs)} subdivisions")
    nohead = [s["num"] for s in secs if not s["heading"]]
    print("  without heading:", nohead[:30], len(nohead))
    print("income-tax-act-1961: no consolidated official source in sources/incometax/; not written")


if __name__ == "__main__":
    main()
