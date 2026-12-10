"""The Constitution as adopted on 26 November 1949, from OCR of the Government of India Press print (1949).

    python3 tools/load_1949.py build/ocr1949/txt build/constitution1949.json

Each page was OCR'd with word boxes (tesseract TSV). The print sets each article's heading as a side note in the outer
margin; the body is one justified column. Per page, the column's left and right edges are the most common word edges;
words outside the column are side notes. Lines are rebuilt from word positions, running heads and page numbers are
dropped, words broken at a line end are joined when the joined word is a word of today's Constitution, and the side
note that starts beside an article becomes its heading, written as today's print writes it: "14. Equality before
law.—The State shall not deny …".

This is OCR: it is compared with today's print only through the replay of the Amendment Acts, and a difference that
the Acts do not explain is reported for a person to look at in the scan, never taken as a fact on its own.
"""
import csv, collections, glob, json, os, re, sys

src, out = sys.argv[1], sys.argv[2]
VOCAB = set()
try:
    for s in json.load(open("build/constitution.json"))["sections"]:
        VOCAB.update(w.lower() for w in re.findall(r"[A-Za-z]+", s["text"]))
except Exception:
    pass


def words_of(tsv):
    r = csv.DictReader(open(tsv, encoding="utf-8", errors="replace"), delimiter="\t", quoting=csv.QUOTE_NONE)
    return [{"t": x["text"], "l": int(x["left"]), "r": int(x["left"]) + int(x["width"]), "y": int(x["top"]),
             "h": int(x["height"]), "c": float(x["conf"])} for x in r if x["level"] == "5" and x["text"].strip()]


def mode_edge(vals, lo, hi):
    c = collections.Counter(v // 8 * 8 for v in vals if lo <= v <= hi)
    return c.most_common(1)[0][0] if c else None


def lines_of(ws):
    ws = sorted(ws, key=lambda w: (w["y"] + w["h"], w["l"]))
    out, cur, cy = [], [], None
    for w in ws:
        b = w["y"] + w["h"]
        if cy is None or abs(b - cy) > max(12, w["h"] * 0.6):
            if cur:
                out.append(cur)
            cur, cy = [w], b
        else:
            cur.append(w)
    if cur:
        out.append(cur)
    return [(min(w["y"] for w in l), " ".join(w["t"] for w in sorted(l, key=lambda w: w["l"]))) for l in out]


def join_broken(t):
    def j(m):
        a, b = m.group(1), m.group(2)
        if (a + b).lower() in VOCAB or (a + "-" + b).lower() not in VOCAB:
            return a + b
        return a + "-" + b
    return re.sub(r"([A-Za-z]+)-\n\s*([a-z]+)", j, t)


pages = []
for f in sorted(glob.glob(os.path.join(src, "*.tsv"))):
    ws = words_of(f)
    if len(ws) < 20:
        continue
    W = max(w["r"] for w in ws)
    # the gutter: the widest blank vertical strip between side notes and text, near either edge
    B = 10
    cov = [0] * (W // B + 2)
    for w in ws:
        for k in range(w["l"] // B, w["r"] // B + 1):
            cov[k] += 1
    # the gutter is the deepest dip in coverage near either edge (a few lines may cross it)
    med = sorted(cov)[len(cov) // 2] or 1
    best = None
    first = next(k for k, c in enumerate(cov) if c)
    last = max(k for k, c in enumerate(cov) if c)
    for lo, hi, left in ((0.06, 0.40, True), (0.60, 0.97, False)):
        zone = range(max(int(lo * W) // B, first + 4), min(int(hi * W) // B, last - 3))
        if not zone:
            continue
        m = min(cov[k] for k in zone)
        k0 = min(zone, key=lambda k: (cov[k], -abs(k - (zone.start + zone.stop) / 2)))
        i, j = k0, k0 + 1
        while i - 1 in zone and cov[i - 1] <= m + 1:
            i -= 1
        while j in zone and cov[j] <= m + 1:
            j += 1
        n_side = sum(1 for w in ws if (w["r"] <= i * B if left else w["l"] >= j * B))
        if m <= 0.3 * med and n_side >= 3:
            score = m / med
            if best is None or score < best[3]:
                best = (i, j, left, score)
    if best is None:
        main, side = ws, []
    elif best[2]:                       # side notes on the left
        main = [w for w in ws if w["l"] >= best[1] * B - B]
        side = [w for w in ws if w["r"] <= best[0] * B + B]
    else:
        main = [w for w in ws if w["r"] <= best[0] * B + B]
        side = [w for w in ws if w["l"] >= best[1] * B - B]
    ml = lines_of(main)
    # running head ("THE CONSTITUTION OF INDIA 3") and part line ("Part I—The Union … —Art. 4.") at the top
    while ml and (re.search(r"CONSTITUTION OF INDIA|^\d+\s*$|^Part\s*\S{1,8}\s*[.—-].{0,100}Arts?\b|^Arts?\.\s*[\d\w-]+\.?$",
                            ml[0][1]) and ml[0][0] < 400):
        ml.pop(0)
    pages.append({"file": os.path.basename(f), "main": ml, "side": lines_of(side)})

# one stream of lines; side notes attached at the vertical position where they start
stream = []
for pi, p in enumerate(pages):
    side = p["side"]
    groups, cur, last = [], [], None
    for y, t in side:
        if last is not None and y - last > 70:
            groups.append(cur); cur = []
        cur.append((y, t)); last = y
    if cur:
        groups.append(cur)
    notes = [(g[0][0], " ".join(t for _, t in g)) for g in groups]
    for y, t in p["main"]:
        stream.append({"page": pi, "y": y, "t": t, "note": None})
    for y, n in notes:
        best = min((s for s in stream if s["page"] == pi), key=lambda s: abs(s["y"] - y), default=None)
        if best is not None and abs(best["y"] - y) < 60:
            best["note"] = (best["note"] + " " + n) if best["note"] else n

text = "\n".join(s["t"] for s in stream)
# OCR of article numbers: "4, (r)" for "4. (1)"
HEAD = re.compile(r"^[^\w(]{0,3}(\d{1,3}[A-Z]?)\s*[.,]\s+(?=\(?[A-Z(“\"]|\(\w\))")
# every line that could start an article; then the longest run of them with rising numbers, in page order
cands, prev = [], ""
for idx, s in enumerate(stream):
    m = HEAD.match(s["t"])
    if m and not re.search(r"\b(?:articles?|and|or|of|to|under|in|clauses?|by)\s*$", prev):
        n = int(re.match(r"\d+", m.group(1)).group())
        if 1 <= n <= 395:
            key = n + (ord(m.group(1)[-1]) - 64) / 100 if m.group(1)[-1].isalpha() else n
            clause1 = bool(re.match(r"\((?:1|I|l|r|x|i)\)\s", s["t"][m.end():]))
            w = 1 + (1 if s["note"] else 0) + (1 if clause1 else 0)
            cands.append((idx, key, m, w))
    prev = s["t"]
best = [0.0] * len(cands)
back = [-1] * len(cands)
for i, (ii, ki, _, wi) in enumerate(cands):
    best[i] = wi
    for j in range(i):
        jj, kj, _, wj = cands[j]
        if kj < ki and ki - kj <= 12 and best[j] + wi > best[i]:
            best[i], back[i] = best[j] + wi, j
i = max(range(len(cands)), key=lambda k: best[k]) if cands else -1
chosen = []
while i >= 0:
    chosen.append(cands[i]); i = back[i]
chosen.reverse()
starts = {c[0]: c[2] for c in chosen}
arts, cur = [], None
for idx, s in enumerate(stream):
    if idx in starts:
        m = starts[idx]
        cur = {"num": m.group(1), "heading": re.sub(r"-\s+", "", s["note"] or "").strip(" .|"),
               "lines": [s["t"][m.end():]], "page": pages[s["page"]]["file"]}
        arts.append(cur)
    elif cur:
        cur["lines"].append(s["t"])


DIG = {"I": "1", "l": "1", "r": "1", "x": "1", "i": "1", "|": "1", "!": "1", "t": "1", "s": "5", "S": "5", "o": "0",
       "O": "0", "Z": "2", "z": "2", "B": "8", "g": "9", "q": "9", "A": "4"}


def fix_numbers(body):
    """Clause numbers misread by OCR: "(r)" or "(I)" where "(1)" must stand, "(s)" for "(5)". A marker is changed
    only when its digits, read through the misreading table, give exactly the next number of the clause sequence."""
    want = 1
    out, last = [], 0
    for m in re.finditer(r"(?:(?<=^)|(?<=[.:;—\-]\s)|(?<=—))\((\w{1,2})\)\s", body):
        lab = m.group(1)
        if lab.isdigit():
            if int(lab) == want or int(lab) == want + 1:
                want = int(lab) + 1
            continue
        mapped = "".join(DIG.get(c, c) for c in lab)
        if re.fullmatch(r"\D?\d\D?", lab) and not lab.isdigit():
            mapped = re.sub(r"\D", "", lab)            # "(x1)" -> "1"
        if mapped.isdigit() and int(mapped) == want and lab not in ("i", "x") or (lab in ("i", "x", "I", "l", "r")
                                                                                  and want == 1 and "(2)" in body):
            out.append((m.start(1), m.end(1), mapped))
            want += 1
    for a, b, t in reversed(out):
        body = body[:a] + t + body[b:]
    # lettered sub-clauses: "(6)" for "(b)" where "(a)" came before and "(b)" is due
    LET = {"6": "b", "5": "b", "0": "c", "o": "c", "4": "d", "8": "g", "9": "g", "q": "g"}
    out, want = [], None
    for m in re.finditer(r"\((\w)\)\s", body):
        lab = m.group(1)
        if lab == "a":
            want = "b"
        elif want and lab == want:
            want = chr(ord(want) + 1)
        elif want and LET.get(lab) == want:
            out.append((m.start(1), m.end(1), want))
            want = chr(ord(want) + 1)
    for a, b, t in reversed(out):
        body = body[:a] + t + body[b:]
    return body


for a in arts:
    body = join_broken("\n".join(a["lines"]))
    body = re.sub(r"\s+", " ", body).strip()
    body = fix_numbers(body)
    a["text"] = f"{a['num']}. {a['heading']}.—{body}"
    del a["lines"]
json.dump({"source": "Government of India Press print, 1949 (Digital Library of India scan, OCR)", "articles": arts},
          open(out, "w"), indent=1, ensure_ascii=False)
nums = [a["num"] for a in arts]
print(f"{len(pages)} pages, {len(arts)} articles; last {nums[-1] if nums else None}")
missing = [str(n) for n in range(1, 396) if str(n) not in nums]
print("missing:", len(missing), missing[:40])
