"""Read the Constitution (Amendment) Acts into structured changes.

    python3 tools/amend_parse.py sources/amendments build/amendments.json

Each Act is read from "BE it enacted" on. Sections ("37. Amendment of article 352.—In article 352 of the
Constitution,— (a) in clause (1), for the words “internal disturbance”, the words “armed rebellion” shall be
substituted; …") are split into items (a), (b), (i), … ; an item that only narrows the place ("in clause (1),—")
passes that place on to the items under it. Each instruction becomes one change:

  {"act": 44, "sec": 37, "target": {"kind": "article", "num": "352"}, "path": ["(1)"],
   "op": "substitute-words" | "insert-words-after" | "insert-words-before" | "omit-words" |
         "substitute-unit" | "insert-unit-after" | "insert-unit-before" | "omit-unit" | "add-at-end" |
         "insert-articles-after" | "substitute-article" | "omit-article" | "reletter" | "other",
   "old": "...", "new": "...", "unit": "clause (4)", "text": "…the words of the Act…"}

Nothing is applied here; tools/amend_apply.py does that against the text and records every place it could not.
"""
import json, re, sys, glob, os, subprocess, collections

src_dir, out = sys.argv[1], sys.argv[-1]

ORD = {"first": 1, "second": 2, "third": 3, "fourth": 4, "fifth": 5, "sixth": 6, "seventh": 7, "eighth": 8,
       "ninth": 9, "tenth": 10, "eleventh": 11, "twelfth": 12, "thirteenth": 13, "fourteenth": 14, "fifteenth": 15,
       "sixteenth": 16, "seventeenth": 17, "eighteenth": 18, "nineteenth": 19, "twentieth": 20, "thirtieth": 30,
       "fortieth": 40, "fiftieth": 50, "sixtieth": 60, "seventieth": 70, "eightieth": 80, "ninetieth": 90,
       "hundredth": 100}
TENS = {"twenty": 20, "thirty": 30, "forty": 40, "fifty": 50, "sixty": 60, "seventy": 70, "eighty": 80,
        "ninety": 90}


def ordinal(words):
    w = words.lower().replace("-", " ").replace("one hundred and", "hundred").split()
    n = 0
    if w and w[0] in ("hundred", "hundredth"):
        n, w = 100, w[1:]
        if not w:
            return 100
    if len(w) == 2 and w[0] in TENS:
        return n + TENS[w[0]] + ORD.get(w[1], 0)
    if len(w) == 1:
        return n + ORD.get(w[0], 0)
    return None


Q_OPEN = "“\"'‘`"
Q_CLOSE = "”\"'’"
QUOTE = r"[“\"'‘`]((?:(?![”\"’]\s*(?:,|;|\.|shall|and\b|$)).)+?)[”\"'’]"   # a quoted string, lazily
KINDS = r"(?:words?|figures?|letters?|brackets?|signs?|marks?|punctuation(?: marks?)?|symbols?|comma|hyphen|" \
        r"dash|full stop|semi-colon|colon|abbreviations?|roman numerals?|numerals?|portion|expression)"
KINDLIST = rf"(?:the\s+)?{KINDS}(?:\s*(?:,|and)\s*(?:the\s+)?{KINDS})*"
ORDW = r"(?:(?:both\s+the|all\s+the|each\s+of\s+the|first|second|third|fourth|fifth|last|opening|closing|long|existing)\s+)?"
UNIT = r"(?:portion|article|clause|sub-clause|proviso|provisos|Explanation|Explanations|paragraph|sub-paragraph|item|" \
       r"entry|entries|Part|Chapter|heading|sub-heading|marginal heading|long title|Schedule|Table|Illustration|" \
       r"articles|clauses|sub-clauses|paragraphs|line)"


def text_of(pdf):
    t = subprocess.run(["pdftotext", "-layout", pdf, "-"], capture_output=True, text=True).stdout
    return t


VOCAB = set()
try:
    _c = json.load(open("build/constitution.json"))
    for _s in _c["sections"]:
        VOCAB.update(w.lower() for w in re.findall(r"[A-Za-z-]+", _s["text"]))
except Exception:
    pass


def dehyphen(t):
    """Join words split at a line end ("Con- stitution") when the joined word is in the Constitution's vocabulary and
    the hyphenated one is not."""
    def j(m):
        a, b = m.group(1), m.group(2)
        if (a + b).lower() in VOCAB and (a + "-" + b).lower() not in VOCAB:
            return a + b
        return m.group(0)
    return re.sub(r"([A-Za-z]+)- ([a-z]+)", j, t)


def operative(t):
    m = re.search(r"B\s?E\s+it\s+enacted", t, re.I) or re.search(r"\b\w{1,3}\s+it\s+enacted\s+by\s+Parliament", t, re.I)
    if not m:
        return None
    body = t[m.start():]
    body = re.sub(r"\f", "\n", body)
    lines = []
    for ln in body.splitlines():
        s = ln.strip()
        if not s or re.fullmatch(r"\d{1,3}", s) or re.match(r"^(?:\d+\.?\s*)?(?:Subs|Ins|Omitted|Vide)\b", s) and len(s) < 120 \
                and False:
            continue
        lines.append(re.sub(r"\s+", " ", s))
    t = dehyphen(" ".join(lines))
    t = re.sub(r"shall\s+be,?\s+and\s+shall\s+be\s+deemed\s+always\s+to\s+have\s+been,?\s+(substituted|inserted|added|omitted)",
               r"shall be \1", t)
    t = re.sub(r"shall\s+be\s+(substituted|inserted|added|omitted),?\s+and\s+shall\s+be\s+deemed\s+always\s+to\s+have\s+been\s+"
               r"(?:substituted|inserted|added|omitted),?", r"shall be \1,", t)
    return t


SEC = re.compile(r"(?:(?<=\s)|^)(\d{1,3})\.\s+((?:Amendment|Insertion|Substitution|Omission|Short title|Addition|"
                 r"Renumbering|Validation|Savings?|Transitional|Repeal|Special provision|Effect|Amendments)"
                 r"[^.]{0,200}?)\.\s*[-—–]+\s*")


MARGIN = re.compile(r"\s(?:Short title and commencement|(?:Amendment|Insertion|Substitution|Omission|Addition)s?\s+of\s+"
                    r"(?:new\s+)?(?:articles?|the\s+\w+\s+Schedule|Schedules?|Parts?|Chapter)(?:\s+[\dA-Z]{1,5}(?:\s*(?:,|and)\s*[\dA-Z]{1,5})*)?)"
                    r"\.?(?=\s)")
SEC2 = re.compile(r"(?:(?<=\s)|^)(\d{1,3})\.\s+(?=(?:\(1\)\s+)?(?:In|After|For|Before|Articles?|At|To|The|Clause|Part)\b)")


def sections(op):
    ms = list(SEC.finditer(op))
    if len(ms) < 2:
        # Gazette layout (2003 on): "2. After article 246 of the Constitution, …" with the side notes run into the
        # text by the text layer or OCR. Take the side notes out and split on the bare section numbers.
        op2 = MARGIN.sub(" ", op)
        ms2 = list(SEC2.finditer(op2))
        out, want = [], 2
        keep = []
        for m in ms2:
            if int(m.group(1)) == want:
                keep.append(m)
                want += 1
        for i, m in enumerate(keep):
            end = keep[i + 1].start() if i + 1 < len(keep) else len(op2)
            out.append((int(m.group(1)), "", op2[m.end():end].strip()))
        if len(out) >= len(ms):
            return out
    out = []
    for i, m in enumerate(ms):
        end = ms[i + 1].start() if i + 1 < len(ms) else len(op)
        out.append((int(m.group(1)), m.group(2), op[m.end():end].strip()))
    # section 1 often has no number in the print ("Short title and commencement.-(1) …")
    return out


LBL = r"\((?:[a-z]{1,3}|[ivxlc]+|\d{1,2}[A-Z]?)\)"


def mask(body):
    """The body with every quoted passage after "namely" (and every short quote) blanked out, same length, so that
    labels inside new text ("(a)", "(i)") are not taken for items of the Act."""
    b = list(body)
    for m in re.finditer(r"namely\s*:?\s*[-—–]*\s*[“\"'‘`]", body):
        a = m.end()
        e = re.search(r"[”\"'’]\s*[;.:]?\s*(?:and\s*)?(?=\([a-z]{1,3}\)\s|\(\d{1,2}\)\s|\d{1,3}\.\s+[A-Z]|$)", body[a:])
        end = a + e.start() if e else len(body)
        for i in range(a, end):
            b[i] = "x" if body[i] not in " " else " "
    for m in re.finditer(r"[“\"‘`][^”\"’;]{0,200}[”\"’]", "".join(b)):
        for i in range(m.start() + 1, m.end() - 1):
            if b[i] in "()":
                b[i] = "x"
    return "".join(b)


def split_items(body, labels="alpha"):
    """Top-level items "(a) …; (b) …" in an instruction body. Returns [(label, text)] or [("", body)]."""
    masked = mask(body)
    # cut at "(a) ", "(b) ", ... that follow a dash, semicolon or "and"; letters in sequence only
    pos, cands = [], []
    lab = r"\([a-z]{1,2}\)" if labels == "alpha" else r"\(\d{1,2}\)"
    for m in re.finditer(r"(?:(?<=[—–-])|(?<=;)|(?<=;\s)|(?<=\band\s)|(?<=:\s)|(?<=,—\s)|(?<=\.\s)|(?<=,\s)|^)\s*(" + lab + r")\s",
                         masked):
        cands.append((m.start(1), m.group(1)))
    seq = []
    want = "(a)" if labels == "alpha" else "(1)"
    for p, l in cands:
        if l == want:
            seq.append((p, l))
            if labels == "alpha":
                want = "(" + chr(ord(l[1]) + 1) + ")" if len(l) == 3 else None
            else:
                want = "(%d)" % (int(l[1:-1]) + 1)
            if want is None:
                break
    if len(seq) < 2 and not (seq and re.search(r"[—–-]\s*$", body[:seq[0][0]].rstrip()) if seq else False):
        return [("", body)]
    out = []
    head = body[:seq[0][0]].strip()
    for i, (p, l) in enumerate(seq):
        e = seq[i + 1][0] if i + 1 < len(seq) else len(body)
        out.append((l, body[p + len(l):e].strip()))
    return [("^", head)] + out


def quoted_after(s, start):
    """The quoted passage that follows `start` (after "namely:—"): from the first opening quote to the last
    closing quote before the end of the item."""
    m = re.search(r"[“\"'‘`]", s[start:])
    if not m:
        return None
    a = start + m.end()
    # the closing quote: the last ” / " / ' followed by ; . , or end
    ends = [x.start() for x in re.finditer(r"[”\"'’](?=\s*(?:[;.,:]|and\b|$))", s)]
    ends = [e for e in ends if e > a]
    if not ends:
        return None
    return s[a:ends[-1]].strip()


def parse_instruction(s):
    """One instruction (scope already removed) -> dict."""
    s = s.strip().rstrip(";").strip()
    s = re.sub(r"\s*;?\s*and$", "", s)
    # "after clauses (a) and (b), for the words …": the place is said again; the words are found anyway
    # misprints in the source copies: "shall be aided" for "added", "the wards" for "the words"
    s = re.sub(r"\bshall\s+be\s+aided\b", "shall be added", s)
    s = re.sub(r"\bthe\s+wards\b", "the words", s)
    s = re.sub(r"^(the\s+words?\s+[“\"])", r"for \1", s) if re.search(r"shall\s+be\s+substituted", s) else s
    # the abbreviated forms of the Seventh Amendment's Schedule: 'for "X" substituted "Y"', 'omit "X"'
    m = re.match(rf"for\s+{QUOTE}\s*,?\s*substituted\s*,?\s*{QUOTE}\s*[;.]?$", s)
    if m:
        return {"op": "substitute-words", "old": m.group(1), "new": m.group(2), "every": False}
    m = re.match(rf"omit\s+{QUOTE}\s*[;.]?\s*(?:and)?$", s)
    if m:
        return {"op": "omit-words", "old": m.group(1), "every": False}
    m = re.match(r"after\s+the\s+existing\s+(proviso|Explanation)\s*,\s*(.*)$", s, re.I)
    if m:
        r = parse_instruction(f"after the {m.group(1)}, {m.group(2)}")
        if r.get("op") != "other":
            return r
    s = re.sub(r"^after\s+(?:the\s+)?(?:clauses?|sub-clauses?|items?)\s+\([\w]+\)(?:\s*(?:,|and)\s*\([\w]+\))*\s*,\s*(?=for\s)",
               "", s, flags=re.I)
    m = re.match(rf"for {KINDLIST}\s*,?\s*{QUOTE}\s*[,;]?\s*(?:wherever (?:it|they) occurs?,?\s*|in\s+(?:both|all)\s+the\s+places\s+where\s+they\s+occur\s*,?\s*)?(?:the\s+)?{KINDLIST}\s*,?\s*"
                 rf"{QUOTE}\s*,?\s*shall\s+(?:respectively\s+)?be\s+substituted", s, re.I)
    if m:
        return {"op": "substitute-words", "old": m.group(1), "new": m.group(2),
                "every": bool(re.search(r"wherever|both the places|all the places", s[:m.end()]))}
    m = re.match(rf"for {KINDLIST}\s*,?\s*{QUOTE}\s*,?\s*(?:in\s+(?:both|all)\s+the\s+places\s+where\s+they\s+occur\s*,?\s*|wherever (?:it|they) occurs?,?\s*)?"
                 rf"the\s+following\s+shall\s+be\s+substituted\s*,?\s*namely\s*:?\s*[-—–]*", s, re.I)
    if m:
        return {"op": "substitute-words", "old": m.group(1), "new": quoted_after(s, m.end()), "every": False}
    m = re.match(rf"for\s+the\s+portion\s+beginning\s+with\s+the\s+words?\s*,?\s*{QUOTE}\s*,?\s*and\s+ending\s+with\s+"
                 rf"the\s+words?\s*,?\s*{QUOTE}\s*,?\s*the\s+following\s+shall\s+be\s+substituted\s*,?\s*namely\s*:?\s*[-—–]*", s, re.I)
    if m:
        return {"op": "substitute-portion", "from": m.group(1), "to": m.group(2), "new": quoted_after(s, m.end())}
    m = re.match(rf"(after|before) {KINDLIST}\s*,?\s*{QUOTE}\s*,?\s*(?:wherever (?:it|they) occurs?,?\s*)?(?:the\s+)?"
                 rf"{KINDLIST}\s*,?\s*{QUOTE}\s*,?\s*shall\s+be\s+inserted", s, re.I)
    if m:
        return {"op": f"insert-words-{m.group(1).lower()}", "old": m.group(2), "new": m.group(3),
                "every": bool(re.search(r"wherever", s[:m.end()]))}
    m = re.match(rf"{KINDLIST}\s*,?\s*{QUOTE}\s*,?\s*(?:occurring [^,]*?,?\s*|wherever (?:it|they) occurs?,?\s*)?shall\s+be\s+omitted",
                 s, re.I)
    if m:
        return {"op": "omit-words", "old": m.group(1), "every": bool(re.search(r"wherever", s[:m.end()]))}
    m = re.match(rf"(?:the\s+)?{KINDLIST}\s*{QUOTE}\s*shall\s+be\s+(?:inserted|added)\s+at\s+the\s+end", s, re.I)
    if m:
        return {"op": "add-at-end", "new": m.group(1)}
    m = re.match(rf"for\s+((?:the\s+)?{UNIT}[^,]{{0,80}}?)\s*,\s*the\s+following\s+[\w\s-]{{1,40}}?\s+shall\s+be\s+"
                 rf"substituted\s*,?\s*namely\s*:?\s*[-—–]*", s, re.I)
    if m:
        return {"op": "substitute-unit", "unit": m.group(1).strip(), "new": quoted_after(s, m.end())}
    m = re.match(rf"(after|before)\s+((?:the\s+)?{UNIT}[^,]{{0,80}}?)\s*,\s*the\s+following\s+[\w\s-]{{1,40}}?\s+"
                 rf"shall\s+be\s+inserted\s*,?\s*namely\s*:?\s*[-—–]*", s, re.I)
    if m:
        return {"op": f"insert-unit-{m.group(1).lower()}", "unit": m.group(2).strip(), "new": quoted_after(s, m.end())}
    m = re.match(rf"(after|before)\s+((?:the\s+)?{UNIT}[^,]{{0,60}}?)\s*,\s*the\s+(?:new\s+)?{UNIT}\s*{QUOTE}\s*shall\s+be\s+inserted", s, re.I)
    if m:
        return {"op": f"insert-unit-{m.group(1).lower()}", "unit": m.group(2).strip(), "new": m.group(3)}
    m = re.match(rf"for\s+((?:the\s+)?{UNIT}[^,]{{0,60}}?)\s*,\s*the\s+(?:new\s+)?{UNIT}\s*{QUOTE}\s*shall\s+be\s+substituted", s, re.I)
    if m:
        return {"op": "substitute-unit", "unit": m.group(1).strip(), "new": m.group(2)}
    m = re.match(rf"the\s+following\s+[\w\s-]{{1,40}}?\s+shall\s+be\s+(?:inserted|added)\s+at\s+the\s+end\s*,?\s*(?:namely\s*)?:?\s*[-—–]*", s, re.I)
    if m:
        return {"op": "add-at-end", "new": quoted_after(s, m.end())}
    m = re.match(rf"the\s+following\s+[\w\s-]{{1,40}}?\s+shall\s+be\s+(?:inserted|added)\s*,?\s*(?:namely\s*)?:?\s*[-—–]*\s*[“\"'‘`]", s, re.I)
    if m:
        return {"op": "add-at-end", "new": quoted_after(s, m.end() - 1)}
    m = re.match(rf"(?:at\s+the\s+end|in\s+the\s+end)\s*,?\s*the\s+following\s+[\w\s-]{{1,40}}?\s+shall\s+be\s+"
                 rf"(?:added|inserted)\s*,?\s*namely\s*:?\s*[-—–]*", s, re.I)
    if m:
        return {"op": "add-at-end", "new": quoted_after(s, m.end())}
    m = re.match(rf"((?:the\s+)?{ORDW}{UNIT}[^;]{{0,80}}?)\s+shall\s+be\s+omitted", s, re.I)
    if m:
        return {"op": "omit-unit", "unit": m.group(1).strip()}
    m = re.match(rf"((?:the\s+)?{UNIT}[^,]{{0,60}}?)\s+shall\s+be\s+(?:re-?lettered|re-?numbered)\s+as\s+([^,;]+)", s, re.I)
    if m:
        return {"op": "reletter", "unit": m.group(1).strip(), "as": m.group(2).strip()}
    return {"op": "other"}


SCOPE = re.compile(rf"^(?:in|to|under)\s+((?:the\s+)?{ORDW}(?:{UNIT}|List\s+[I]+|State\s+List|Union\s+List|Concurrent\s+List)"
                   rf"(?:\s*[“\"][^”\"]{{1,60}}[”\"])?[^,—–]{{0,120}}?)\s*,\s*[-—–]*\s*", re.I)


def walk(text, scope, out, ctx):
    """Split `text` into items, peel scope phrases, and parse instructions."""
    items = split_items(text)
    if items[0][0] != "^":
        items = split_items(text, "num")
    if items[0][0] == "^":
        head = items[0][1]
        sub = items[1:]
        hs = head
        sc = list(scope)
        while True:
            m = SCOPE.match(hs)
            if not m:
                break
            sc.append(m.group(1).strip())
            hs = hs[m.end():]
        if hs.strip(" ,—–-:"):
            # the head itself carries an instruction (rare) before the items
            r = parse_instruction(hs)
            if r["op"] != "other":
                r.update(ctx, path=sc, text=hs)
                out.append(r)
        for lbl, t in sub:
            walk(t, sc, out, ctx)
        return
    t = items[0][1]
    sc = list(scope)
    while True:
        m = SCOPE.match(t)
        if not m:
            break
        sc.append(m.group(1).strip())
        t = t[m.end():]
    # roman sub-items under a scope: "(i) …; (ii) …"
    rom = list(re.finditer(r"(?:(?<=[—–-])|(?<=;)|(?<=\band)|^)\s*(\((?:i|ii|iii|iv|v|vi|vii|viii|ix|x|xi|xii)\))\s", mask(t)))
    if len(rom) >= 2 and rom[0].group(1) == "(i)":
        for i, m in enumerate(rom):
            e = rom[i + 1].start() if i + 1 < len(rom) else len(t)
            walk(t[m.end():e], sc, out, ctx)
        return
    r = parse_instruction(t)
    r.update(ctx, path=sc, text=t[:600])
    out.append(r)


def target_of(heading, body):
    m = re.match(r"(?:In|in)\s+((?:(?:clause|sub-clause|the\s+\w+\s+proviso|proviso|Explanation)\s*(?:\([\w]+\))?\s+(?:to|of)\s+)+)"
                 r"article\s+([\dA-Z]+)\s+of\s+the\s+Constitution\s*,?\s*[-—–]*\s*", body)
    if m:
        path = [x.strip() for x in re.findall(r"((?:clause|sub-clause|the\s+\w+\s+proviso|proviso|Explanation)\s*(?:\([\w]+\))?)",
                                               m.group(1))][::-1]
        return {"kind": "article", "num": m.group(2), "path": path}, body[m.end():]
    m = re.match(r"(?:In|in|To|to)\s+(article|articles|the\s+[\w-]+\s+Schedule|Part|Chapter)\s*([\dA-Z]*)\s+(?:of|to)\s+the\s+"
                 r"Constitution\s*(?:\([^)]*\))?\s*(?:as\s+(?:inserted|amended|substituted)\s+by\s+[^,]{1,80})?,?\s*[-—–]*\s*", body)
    if m:
        return {"kind": m.group(1).lower(), "num": m.group(2)}, body[m.end():]
    return None, body


def handle(sno, head, body, changes, n):
    tgt, rest = target_of(head, body)
    ctx = {"act": n, "sec": sno, "heading": head, "target": tgt}
    if tgt is None:
        # whole-article instructions: "After article 31 of the Constitution, the following article shall be
        # inserted, namely:—" / "Article 31 of the Constitution shall be omitted" / "For article 74 …"
        m = re.match(r"At\s+the\s+end\s+of\s+((?:(?:clause|sub-clause|proviso|Explanation)\s*(?:\(\w+\))?\s+(?:to|of)\s+)*)article\s+([\dA-Z]+)\s+of\s+the\s+"
                     r"Constitution\s*,?\s*the\s+following\s+[\w\s]*?shall\s+be\s+(?:added|inserted)", body, re.I)
        if m:
            ctx["target"] = {"kind": "article", "num": m.group(2)}
            path = [x.strip() for x in re.findall(r"((?:clause|sub-clause|proviso|Explanation)\s*(?:\(\w+\))?)", m.group(1))][::-1]
            changes.append(dict(ctx, op="add-at-end", new=quoted_after(body, m.end()), path=path, text=body[:600]))
            return
        m = re.match(r"(After|Before)\s+the\s+([\w-]+)\s+Schedule\s+to\s+the\s+Constitution\s*,?\s*the\s+following\s+Schedule\s+shall\s+be\s+"
                     r"(?:added|inserted)", body, re.I)
        if m:
            changes.append(dict(ctx, op="insert-schedule-" + m.group(1).lower(), anchor=m.group(2),
                                new=quoted_after(body, m.end()), path=[], text=body[:600]))
            return
        m = re.match(r"(After|Before)\s+article\s+([\dA-Z]+)\s+of\s+the\s+Constitution\s*(?:as\s+(?:inserted|amended)\s+by\s+[^,]{1,60})?(?:\s+and\s+before\s+[^,]{1,80})?,?\s*the\s+following\s+"
                     r"(?:new\s+)?(?:article|articles|Part|Chapter)[^,]*?shall\s+be\s+inserted", body, re.I)
        if m:
            changes.append(dict(ctx, op="insert-articles-" + m.group(1).lower(), anchor=m.group(2),
                                new=quoted_after(body, m.end()), path=[], text=body[:600]))
            return
        m = re.match(r"(After|Before)\s+(Part\s+[IVXLC]+[A-Z]?|Chapter\s+[IVXLC]+)\s+of\s+the\s+Constitution\s*,?\s*the\s+following\s+"
                     r"(?:new\s+)?(?:Part|Chapter)[^,]*?shall\s+be\s+inserted", body, re.I)
        if m:
            changes.append(dict(ctx, op="insert-part-" + m.group(1).lower(), anchor=m.group(2),
                                new=quoted_after(body, m.end()), path=[], text=body[:600]))
            return
        m = re.match(r"For\s+articles\s+([\dA-Z]+(?:\s*(?:,|and)\s*[\dA-Z]+)+)\s+of\s+(?:articles\s+)?the\s+Constitution\s*,?\s*the\s+"
                     r"following\s+[\w\s]*?shall\s+be\s+substituted", body, re.I)
        if m:
            changes.append(dict(ctx, op="substitute-articles", anchor=m.group(1), new=quoted_after(body, m.end()),
                                path=[], text=body[:600]))
            return
        if not re.search(r"shall\s+be\s+(?:substituted|inserted|omitted|added|re-?lettered|re-?numbered)", body):
            changes.append(dict(ctx, op="not-an-amendment", path=[], text=body[:300]))
            return
        m = re.match(r"For\s+article\s+([\dA-Z]+)\s+of\s+the\s+Constitution\s*,?\s*the\s+following\s+[\w\s]*?"
                     r"shall\s+be\s+substituted", body, re.I)
        if m:
            changes.append(dict(ctx, op="substitute-article", anchor=m.group(1), new=quoted_after(body, m.end()),
                                path=[], text=body[:600]))
            return
        m = re.match(r"(?:Articles?)\s+([\dA-Z]+(?:\s*(?:,|and|to)\s*[\dA-Z]+)*)\s+of\s+the\s+Constitution\s+shall\s+be\s+"
                     r"omitted", body, re.I)
        if m:
            changes.append(dict(ctx, op="omit-article", anchor=m.group(1), path=[], text=body[:600]))
            return
        changes.append(dict(ctx, op="other", path=[], text=body[:600]))
        return
    walk(rest, [], changes, ctx)


SCHED_ENTRY = re.compile(r'(?:(?<=^)|(?<=[.;:\"”]\s)|(?<=[.;:]))\s*(Articles?\s+\d+[A-Z]*(?:\s*(?:,|and)\s*\d+[A-Z]*)*|Part\s+[IVXL]+[A-Z]?)\s*\.\s*[-—–]+\s*')
U2 = r"(?:the\s+)?(?:proviso|Explanation|heading|marginal heading|(?:sub-)?clauses?\s*\([\w]+\)(?:\s*\([\w]+\))?(?:\s*(?:,|and)\s*\([\w]+\))*(?:\s+of\s+clause\s*\(\w+\))?|proviso\s+to\s+clause\s*\(\w+\))"


def schedule_changes(sch, n):
    """A Schedule of "consequential and minor amendments" (the 7th Amendment, 1956): "Article 309.—Omit "or
    Rajpramukh". Article 16.—In clause (3), for "…" substitute "…"." Each entry gives one or more instructions."""
    out = []
    ms = list(SCHED_ENTRY.finditer(sch))
    for i, m in enumerate(ms):
        head = m.group(1)
        body = sch[m.end(): ms[i + 1].start() if i + 1 < len(ms) else len(sch)]
        nums = re.findall(r"\d+[A-Z]*", head) if head.lower().startswith("article") else []
        if not nums:
            continue
        for part in re.split(r"(?<=[\"”'’.])\s*,?\s*(?:and\s+)?(?=in\s+(?:the\s+)?(?:clause|sub-clause|proviso|Explanation)|for\s+[\"“]|omit\s+[\"“]|\(\w\)\s+(?:In|For|Omit))", body, flags=re.I):
            part = re.sub(r"^\(\w\)\s+", "", part.strip())
            path = []
            pm = re.match(rf"In\s+({U2})\s*,?\s*", part, re.I)
            if pm:
                units = re.findall(r"(?:sub-)?clause\s*\(\w+\)|proviso|Explanation", pm.group(1))
                path = [pm.group(1)] if len(re.findall(r"\(", pm.group(1))) <= 1 or " of " in pm.group(1) else []
                part = part[pm.end():]
            for x in re.finditer(rf"omit\s+{QUOTE}((?:\s+and\s+{QUOTE})*)", part, re.I):
                olds = [x.group(1)] + re.findall(QUOTE, x.group(2) or "")
                for o in olds:
                    for num in nums:
                        out.append({"act": n, "sec": 0, "target": {"kind": "article", "num": num}, "path": path,
                                    "op": "omit-words", "old": o.strip().rstrip("."), "every": not path,
                                    "text": (head + ". " + part)[:400]})
            for x in re.finditer(rf"for\s+{QUOTE}\s*,?\s*substitute[-—–\s]*{QUOTE}", part, re.I):
                for num in nums:
                    out.append({"act": n, "sec": 0, "target": {"kind": "article", "num": num}, "path": path,
                                "op": "substitute-words", "old": x.group(1), "new": x.group(2), "every": not path,
                                "text": (head + ". " + part)[:400]})
            x = re.search(rf"after\s+{QUOTE}\s*,?\s*insert\s+{QUOTE}", part, re.I)
            if x:
                for num in nums:
                    out.append({"act": n, "sec": 0, "target": {"kind": "article", "num": num}, "path": path,
                                "op": "insert-words-after", "old": x.group(1), "new": x.group(2), "every": False,
                                "text": (head + ". " + part)[:400]})
    return out


def parse_text(op, n):
    changes = []
    sm = re.search(r"THE\s+SCHEDULE\s*\(See\s+section\s+\d+\)\s*CONSEQUENTIAL\s+AND\s+MINOR\s+AMENDMENTS[^.]*?CONSTITUTION", op)
    if sm:
        changes += schedule_changes(op[sm.end():], n)
        op = op[:sm.start()]
    secs = sections(op)
    for sno, head, body in secs:
        if re.match(r"Short title", head) or re.match(r"\(1\)\s+This Act may be called", body):
            continue
        subs = split_items(body, "num")
        tg0, _ = target_of(head, body)
        if tg0 is None and subs[0][0] == "^" and len(subs) > 2 and not subs[0][1].strip():
            parts = [t for _, t in subs[1:]]
        else:
            parts = [body]
        for part in parts:
            handle(sno, head, part, changes, n)
    return changes, len(secs)


KEYS = ["article", "articles", "clause", "clauses", "substituted", "inserted", "omitted", "words", "Constitution",
        "following", "namely", "proviso", "Schedule", "sub-clause", "paragraph", "entry", "figures", "letter"]


def _near(a, b):
    """a and b differ by one letter changed, or one added or dropped."""
    if a == b or abs(len(a) - len(b)) > 1:
        return False
    if len(a) == len(b):
        return sum(x != y for x, y in zip(a, b)) == 1
    s, l = (a, b) if len(a) < len(b) else (b, a)
    return any(l[:i] + l[i + 1:] == s for i in range(len(l)))


VOCAB.update(["heading", "headings", "marginal", "hearing", "controller", "secretary", "manager", "printed",
              "published", "gazette", "extraordinary", "ministry", "legislative", "department"])
BYLEN = {}
for _v in VOCAB:
    if len(_v) >= 5:
        BYLEN.setdefault(len(_v), []).append(_v)


def ocr_fix(t):
    """OCR misreadings of the few words the instructions turn on ("asticle" for "article"). Only words of 5+ letters
    one letter away from a key word, and not themselves English words of the Constitution, are changed."""
    def fix(m):
        w = m.group(0)
        if len(w) < 5 or w.lower() in VOCAB:
            return w
        for k in KEYS:
            if _near(w, k):
                return k
        near = [v for v in BYLEN.get(len(w), ()) if _near(w.lower(), v)]   # one word of the Constitution, one letter off
        if len(near) == 1:
            return near[0] if w[0].islower() else near[0].capitalize()
        return w
    return re.sub(r"[A-Za-z-]+", fix, t)


def candidates(pdf, n):
    import sys as _s
    _s.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
    from pdfcol import main_column_text
    out = []
    t = text_of(pdf)
    if operative(t):
        out.append((pdf + "#layout", operative(t)))
    try:
        mc = main_column_text(pdf)
        if operative(mc):
            out.append((pdf + "#column", operative(mc)))
    except Exception:
        pass
    o = os.path.join(os.path.dirname(pdf), "ocr", "amend-%03d.txt" % n)
    if os.path.exists(o) and operative(ocr_fix(open(o).read())):
        out.append((o, operative(ocr_fix(open(o).read()))))
    return out


def best_reading(pdfs, n):
    best = None
    for pdf in pdfs:
        for src, op in candidates(pdf, n):
            op = re.sub(r"\s\d{0,3}\s*THE\s+GAZETTE\s+OF\s+INDIA\s+EXTRAORDINARY\s*\[\s*P\s?ART\s+I+\s*[—–-]+\s*S\s?EC\s*\.?\s*\d\s*\]",
                        " ", op)
            ws = re.findall(r"[a-z]{5,}", op)
            if ws and sum(w not in VOCAB for w in ws) / len(ws) > 0.04:     # a scan's text layer: OCR noise
                op = ocr_fix(op)
            if "#column" in src:
                # line numbers of the Bill/Gazette margin that fall inside the column
                op = re.sub(r"(?<=[a-z,;]) (?:5|10|15|20|25|30|35|40|45) (?=[a-z“\"(‘]|\d{4})", " ", op)
            ch, ns = parse_text(op, n)
            good = sum(1 for c in ch if c["op"] not in ("other",))
            lines_nums = len(re.findall(r"\s(?:5|10|15|20|25|30|35|40)\s", op)) > 10
            leak = sum(1 for c in ch if re.search(r"\b(?:Amendment|Insertion|Substitution|Omission) of\b|Secy\.",
                                                  (c.get("old") or "") + (c.get("new") or "")))
            score = (good - 2 * leak - (3 if lines_nums and "#layout" in src else 0), -sum(1 for c in ch if c["op"] == "other"),
                     "#column" in src)
            if best is None or score > best[0]:
                best = (score, src, ch, ns)
    return best


if __name__ == "__main__":
    counts = collections.Counter()
    acts = []
    if src_dir == "--bill":
        pdf, num = sys.argv[2], int(sys.argv[3])
        out = sys.argv[4]
        b = best_reading([pdf], num)
        acts.append({"act": num, "file": b[1], "sections": b[3], "changes": b[2]})
        for c in b[2]:
            counts[c["op"]] += 1
    else:
        files = sorted(glob.glob(os.path.join(src_dir, "amend-*.pdf")))
        by_no = {}
        for f in files:
            by_no.setdefault(int(re.match(r"amend-(\d+)", os.path.basename(f)).group(1)), []).append(f)
        for n in sorted(by_no):
            b = best_reading(by_no[n], n)
            if not b:
                acts.append({"act": n, "file": by_no[n][0], "error": "no operative text"})
                counts["act-without-text"] += 1
                continue
            acts.append({"act": n, "file": b[1], "sections": b[3], "changes": b[2]})
            for c in b[2]:
                counts[c["op"]] += 1
    json.dump({"acts": acts, "counts": counts}, open(out, "w"), indent=1, ensure_ascii=False)
    tot = sum(counts[k] for k in counts if k != "act-without-text")
    print(f"{len(acts)} Acts, {tot} changes read; not understood: {counts['other']}; Acts without text: "
          f"{counts['act-without-text']}")
    print(dict(counts.most_common()))
