"""Read the First Schedule of the Bharatiya Nagarik Suraksha Sanhita, 2023 (classification of offences) from the
Gazette's word positions, and write one record per row.

    python3 tools/parse_bnss_schedule.py [src/bnss/250884.bbox.html] [build/bnss-schedule1.json]

Source: Gazette of India, Extraordinary, Part II Section 1, CG-DL-E-25122023-250884 (pdftotext -bbox-layout).

Part I (offences under the Bharatiya Nyaya Sanhita) has six columns: section, offence, punishment, cognizable or
non-cognizable, bailable or non-bailable, court by which triable. Cells wrap across lines, so the columns are split by
x position, not by text: on each page the column-number line ("1 2 3 4 5 6") gives the page's grid, and the left edge
of columns 4-6 is read from the first word of the cells that open there ("Cognizable.", "According", "Bailable.",
"Court", ...). A row starts where column 1 has a section label, or, with no label, after a wider line gap where
column 3 or 4 opens with a capital: such a row belongs to the last labelled section (e.g. s.55's second row).

Part II (offences against other laws) is a three-row table keyed by the punishment; it is read from the text.
"""
import html, json, re, sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / "src/bnss/250884.bbox.html"
OUT = Path(sys.argv[2]) if len(sys.argv) > 2 else ROOT / "build/bnss-schedule1.json"
SOURCE = "Gazette of India, Extraordinary, Part II Section 1 (CG-DL-E-25122023-250884), The First Schedule"

COL4_START = {"According", "Cognizable.", "Non-cognizable.", "Cognizable", "Non-cognizable", "Non-"}
COL5_START = {"According", "Bailable.", "Non-bailable.", "Bailable", "Non-bailable", "Non-"}
COL6_START = {"Court", "Any", "Magistrate", "The", "Metropolitan", "Chief"}
ROW_GAP = 12.5          # points; lines inside a row are ~9.5-10.5 apart, rows ~14-16
LABEL = re.compile(r"^(\d+)(?:\s*\(.*)?$")


def pages(src):
    out = []
    for p in src.split("<page ")[1:]:
        ws = [(float(a), float(b), float(c), float(d), html.unescape(t)) for a, b, c, d, t in re.findall(
            r'<word xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="([\d.]+)">(.*?)</word>', p)]
        out.append(ws)
    return out


def lines_of(ws):
    """Group words into lines by yMin (within 3pt), top to bottom."""
    ls = []
    for w in sorted(ws, key=lambda w: (w[1], w[0])):
        if ls and abs(ls[-1][0] - w[1]) <= 3:
            ls[-1][1].append(w)
        else:
            ls.append([w[1], [w]])
    return [(y, sorted(ws, key=lambda w: w[0])) for y, ws in ls]


def header_line(ls):
    """The column-number line '1 2 3 4 5 6': index into ls and the x centre of each number."""
    for i, (y, ws) in enumerate(ls):
        t = [w[4] for w in ws]
        if t == ["1", "2", "3", "4", "5", "6"]:
            return i, [(w[0] + w[2]) / 2 for w in ws]
    return None, None


def grid(data, c):
    """Left edges of columns 2..6 on one page."""
    xs = [w for _, ws in data for w in ws]
    e2 = min((w[0] for w in xs if c[0] + 5 < w[0] < c[1]), default=88) - 2
    near = Counter(round(w[0]) for w in xs if 185 <= w[0] <= c[2])
    e3 = (min(x for x, n in near.items() if n >= 3) if near else 192) - 2
    e4 = min((w[0] for w in xs if w[4] in COL4_START and c[2] + 20 < w[0] < c[4]), default=(c[2] + c[3]) / 2) - 2
    e5 = min((w[0] for w in xs if w[4] in COL5_START and e4 + 40 < w[0] < c[5]), default=(c[3] + c[4]) / 2) - 2
    e6 = min((w[0] for w in xs if w[4] in COL6_START and e5 + 40 < w[0]), default=(c[4] + c[5]) / 2) - 2
    return [e2, e3, e4, e5, e6]


def split(ws, edges):
    cells = [[] for _ in range(6)]
    for w in ws:
        k = sum(1 for e in edges if w[0] >= e)
        cells[k].append(w[4])
    return [" ".join(c) for c in cells]


WORDS = set()      # every word of the Gazette, to tell "imprison-|ment" (a split word) from "house-|trespass"


def join_cell(parts):
    s = ""
    for p in parts:
        if not p:
            continue
        m = re.search(r"([A-Za-z]+)-$", s)
        if s.endswith("-") and p[:1].isupper():
            s = s + p                          # "Vice-" + "President"
        elif m and p[:1].islower():
            head, tail = m.group(1), re.match(r"[a-z]+", p).group(0)
            if (head + tail).lower() in WORDS and (head + "-" + tail).lower() not in WORDS:
                s = s[:-1] + p                 # "imprison-" + "ment"
            else:
                s = s + p                      # "house-" + "trespass", "one-" + "fourth"
        else:
            s = (s + " " + p) if s else p
    return re.sub(r"\s+", " ", s).strip()


def norm_cog(t):
    x = t.lower().rstrip(".")
    if x == "cognizable":
        return "cognizable"
    if x == "non-cognizable":
        return "non-cognizable"
    if x.startswith("according as"):
        return "as abetted" if "abetted" in x else "as offence"
    return t


def norm_bail(t):
    x = t.lower().rstrip(".")
    if x == "bailable":
        return "bailable"
    if x == "non-bailable":
        return "non-bailable"
    if x.startswith("according as"):
        return "as abetted" if "abetted" in x else "as offence"
    return t


def norm_court(t):
    x = re.sub(r"\s+", " ", t.lower()).rstrip(".")
    table = {
        "court of session": "session",
        "magistrate of the first class": "magistrate-first-class",
        "any magistrate": "any-magistrate",
    }
    if x in table:
        return table[x]
    if "abetted is triable" in x:
        return "as abetted"
    if "by which" in x:
        return "as offence"
    return "other"


def parse_part1(pg):
    rows, cur, prev_y, last_sec, last_label = [], None, None, None, None
    started = False
    for pi, ws in enumerate(pg):
        txt = " ".join(w[4] for w in ws)
        if not started:
            if "CLASSIFICATION" not in txt and "LASSIFICATION" not in txt:
                continue
            started = True
        ls = lines_of(ws)
        hi, c = header_line(ls)
        if hi is None:
            continue
        data = []
        for y, lw in ls[hi + 1:]:
            t = " ".join(w[4] for w in lw)
            if t.startswith("II.—") or "AGAINST OTHER LAWS" in t:
                break
            data.append((y, lw))
        edges = grid(data, c)
        prev_y = None
        for y, lw in data:
            cells = split(lw, edges)
            gap = (y - prev_y) if prev_y is not None else 99
            prev_y = y
            label = cells[0].strip()
            opens = any(cells[k][:1].isupper() for k in (2, 3))
            if label or (gap > ROW_GAP and opens):
                if label:
                    m = LABEL.match(label.replace(" ", "")) or LABEL.match(label)
                    if not m:
                        raise SystemExit(f"page {pi + 1}: unreadable section label {label!r}")
                    last_sec, last_label = int(m.group(1)), re.sub(r"\s+", "", label)
                cur = {"section": last_sec, "label": last_label if label else "", "page": pi + 1,
                       "cells": [[] for _ in range(6)]}
                rows.append(cur)
                for k in range(1, 6):
                    cur["cells"][k].append(cells[k])
            else:
                if cur is None:
                    raise SystemExit(f"page {pi + 1}: text before the first row")
                for k in range(1, 6):
                    cur["cells"][k].append(cells[k])
        if any(" ".join(w[4] for w in lw).startswith("II.—") for _, lw in ls):
            break
    out, idx = [], Counter()
    for r in rows:
        off, pun, cog, bail, court = (join_cell(r["cells"][k]) for k in range(1, 6))
        idx[r["section"]] += 1
        out.append({
            "section": r["section"], "label": r["label"], "row_index": idx[r["section"]], "page": r["page"],
            "offence": off, "punishment_text": pun,
            "cognizable_raw": cog, "cognizable": norm_cog(cog),
            "bailable_raw": bail, "bailable": norm_bail(bail),
            "court": court, "court_norm": norm_court(court),
            "heading": not (pun or cog or bail or court),
            "punishment": read_punishment(pun),
        })
    return out


# ---- punishment words → a severity reading ---------------------------------------------------------------------
NUM = {"one": 1, "two": 2, "three": 3, "four": 4, "five": 5, "six": 6, "seven": 7, "eight": 8, "nine": 9, "ten": 10,
       "eleven": 11, "twelve": 12, "fourteen": 14, "fifteen": 15, "twenty": 20, "thirty": 30}


def _n(s):
    s = s.lower()
    return int(s) if s.isdigit() else NUM.get(s)


def read_punishment(t):
    """Death / life / longest term in months / fine-only, as the words state them. Relative terms ('same as',
    'one-half of the longest term') are kept as `relative`."""
    x = t.lower().replace("imprison- ment", "imprisonment")
    r = {"death": "death" in x, "life": "for life" in x or "natural life" in x,
         "maxMonths": 0, "minMonths": 0, "fineOnly": False, "relative": False}
    if re.search(r"same as|according as|one-(half|fourth|eighth)|one half|longest term|provided for the offence|^punishment (for|of)", x):
        r["relative"] = True
    terms = []
    for m in re.finditer(r"(\d+|one|two|three|four|five|six|seven|eight|nine|ten|eleven|twelve|fourteen|fifteen|"
                         r"twenty|thirty)\s+(years?|months?|days?)", x):
        n, u = _n(m.group(1)), m.group(2)
        mon = n * 12 if u.startswith("year") else n if u.startswith("month") else 0
        pre = x[max(0, m.start() - 25):m.start()]
        if mon == 0:
            r["short"] = True                  # a term in days
        terms.append((mon, "not less than" in pre or "less than" in pre and "not" in pre))
    if "community service" in x and not terms and "fine" not in x:
        r["community"] = True
    if re.search(r"\d+\s+hours", x):
        r["short"] = True
    if terms:
        r["maxMonths"] = max((t for t, lo in terms if not lo), default=0)
        mins = [t for t, lo in terms if lo]
        if mins:
            r["minMonths"] = min(mins)
        if r["maxMonths"] == 0 and mins and not r["life"] and not r["death"]:
            r["minOnly"] = True                # "not less than 7 years": a floor, no ceiling stated
    r["fineAlone"] = bool(re.search(r"\bor (with )?fine\b", x))
    if not terms and not r["life"] and not r["death"] and not r["relative"] and "fine" in x \
            and "imprisonment" not in x:
        r["fineOnly"] = True
        r["fineAlone"] = True
    return r


def severity(p):
    """The class Part II and bail turn on: death, life, >7 years, 3-7 years, <3 years, fine only."""
    if p.get("relative"):
        return "relative"
    if p["death"]:
        return "death"
    if p["life"]:
        return "life"
    if p.get("minOnly"):
        return "min-only"
    if p["fineOnly"]:
        return "fine"
    if p.get("community"):
        return "community"
    m = p["maxMonths"]
    if m > 84:
        return ">7y"
    if m >= 36:
        return "3-7y"
    if m > 0 or p.get("short"):
        return "<3y"
    return "unknown"


PART2 = [
    {"row": 1, "offence": "If punishable with death, imprisonment for life, or imprisonment for more than 7 years.",
     "range": {"death": True, "life": True, "minExclusiveMonths": 84}, "cognizable": "cognizable",
     "bailable": "non-bailable", "court": "Court of Session.", "court_norm": "session"},
    {"row": 2, "offence": "If punishable with imprisonment for 3 years and upwards but not more than 7 years.",
     "range": {"minMonths": 36, "maxMonths": 84}, "cognizable": "cognizable", "bailable": "non-bailable",
     "court": "Magistrate of the first class.", "court_norm": "magistrate-first-class"},
    {"row": 3, "offence": "If punishable with imprisonment for less than 3 years or with fine only.",
     "range": {"maxExclusiveMonths": 36, "fineOnly": True}, "cognizable": "non-cognizable", "bailable": "bailable",
     "court": "Any Magistrate.", "court_norm": "any-magistrate"},
]


def check_part2(pg):
    """Part II is hand-copied above; confirm each cell's words stand in the Gazette's page."""
    words = " ".join(w[4] for ws in pg for w in ws)
    words = re.sub(r"\s+", " ", words)
    for r in PART2:
        for k in ("offence", "court"):
            if r[k] not in words:
                raise SystemExit(f"Part II row {r['row']}: {r[k]!r} not found in the Gazette text")


def main():
    pg = pages(SRC.read_text(encoding="utf-8"))
    WORDS.update(re.sub(r"[^a-z-]", "", w[4].lower()) for ws in pg for w in ws)
    rows = parse_part1(pg)
    check_part2(pg)
    for r in rows:
        r["severity"] = "heading" if r["heading"] else severity(r["punishment"])
    doc = {"source": SOURCE, "part1_rows": len(rows), "part1": rows, "part2": PART2}
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(json.dumps(doc, indent=1, ensure_ascii=False), encoding="utf-8")
    print(f"{OUT}: {len(rows)} rows, {len({r['section'] for r in rows})} sections, Part II {len(PART2)} rows")


if __name__ == "__main__":
    main()
