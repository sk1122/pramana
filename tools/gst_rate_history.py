#!/usr/bin/env python3
"""The CGST rate schedule as it stood on any date, built by applying the amending notifications to the original.

    python3 tools/gst_rate_history.py

Inputs:
  build/gst-rates.json          Schedules I-VI of 1/2017-Central Tax (Rate) as first issued (tools/parse_gst.py)
  build/gst-notifications.json  every GST notification: date, amended_by, rescinded_by, supersedes
  sources/gst/notifications/    the PDFs, read again with pdftotext -layout (the JSON keeps only 20,000 characters)
Output:
  build/gst-rate-history.json   for every row (base notification, Schedule, S. No.) a list of versions
                                {from, to, schedule, cgst_rate, hsn, description, by, clause, date_basis}

Rules followed:
  * An amendment takes effect on its stated "shall come into force" date; failing that, on its date of issue. Which
    of the two was used is recorded in date_basis.
  * Amendments are applied in order of issue (the chain each notification's "last amended by" note records).
  * Only instructions that can be applied mechanically are applied: insertion, omission and substitution of serial
    numbers; substitution of a column; "for the words X the words Y"; "the words X shall be omitted"; "after the words
    X the words Y shall be inserted". The words X must occur exactly once in the entry as it then stands. Anything
    else (Gazette page/line corrigenda, Explanations, Lists, Annexures, words not found) goes into "unapplied" with
    the instruction text. Nothing is guessed.
  * 9/2025-Central Tax (Rate) superseded 1/2017-Central Tax (Rate) from 22 September 2025 and issued its own
    Schedules I-VII; from that date rows come from 9/2025 and its own amendments.
"""
import json
import re
import subprocess
import sys
from datetime import date, timedelta
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "sources" / "gst"
BUILD = ROOT / "build"
OUT = BUILD / "gst-rate-history.json"

BASE1 = "1/2017-Central Tax (Rate)"
BASE2 = "9/2025-Central Tax (Rate)"
RATES = {BASE1: {"I": "2.5%", "II": "6%", "III": "9%", "IV": "14%", "V": "1.5%", "VI": "0.125%"},
         BASE2: {"I": "2.5%", "II": "9%", "III": "20%", "IV": "1.5%", "V": "0.125%", "VI": "0.75%", "VII": "14%"}}
MONTHS = {m: i + 1 for i, m in enumerate("january february march april may june july august september october "
                                          "november december".split())}


def pdf_text(rel):
    r = subprocess.run(["pdftotext", "-layout", "-q", str(SRC / rel), "-"], capture_output=True, timeout=120)
    return r.stdout.decode("utf-8", "replace")


def iso(d):
    return d.isoformat() if d else None


def parse_day(s):
    m = re.search(r"(\d{1,2})\s*(?:st|nd|rd|th)?\s*(?:(?:day\s+)?of\s+)?([A-Za-z]+),?\s*(\d{4})", s)
    if not m or m.group(2).lower() not in MONTHS:
        return None
    return date(int(m.group(3)), MONTHS[m.group(2).lower()], int(m.group(1)))


# ------------------------------------------------------------------ rows from layout text

HSN_WORDS = {"to", "or", "and", "other", "than", "except", "chapter", "chapters", "heading", "headings", "any", "of",
             "sub-heading", "tariff", "item", "including", "excluding", "all"}


def hsn_token(tok, first=False):
    pieces = [x for x in re.split(r"[\[\]()]", tok) if x.strip(",;.“”\"‘’")]
    if len(pieces) > 1:
        return all(hsn_token(x) for x in pieces)
    t = tok.strip("[](),;.“”\"‘’")
    if not t:
        return True
    if re.fullmatch(r"\d{1,8}(?:or|and)?|[-–]", t):
        return True
    low = t.lower()
    if low in HSN_WORDS:
        # a capitalised word other than Any/Chapter/Except starts the description
        if t[0].isupper() and low not in ("any", "chapter", "chapters", "except", "or", "and", "other"):
            return False
        if t[0].isupper() and low == "other" and not tok.startswith("["):
            return False
        return True
    return False


def split_hsn(text):
    """'0202,  0203 All goods ...' -> ('0202, 0203', 'All goods ...', column offset of the description)."""
    toks = list(re.finditer(r"\S+", text))
    k = 0
    while k < len(toks) and hsn_token(toks[k].group(), k == 0):
        k += 1
    # "Any chapter" / "Chapter 87" is HSN; but a lone "All" at the start is description
    while k > 0 and toks[k - 1].group().strip("[](),").lower() in ("of", "all", "including"):
        k -= 1
    if k == len(toks):
        return text.strip(), "", None
    if k == 0:
        return "", text.strip(), toks[0].start() if toks else None
    return text[:toks[k].start()].strip(), text[toks[k].start():].strip(), toks[k].start()


def hsn_like(chunk):
    toks = chunk.split()
    return bool(toks) and all(hsn_token(t) for t in toks) and bool(re.search(r"\d|\]|\[", chunk))


ROW_RE = re.compile(r"^(\s*)[“\"‘]?\s*(\d{1,3}(?:\s?[A-Z]{1,3}\d?)?)(\.?)(?=\s)\s+(\S.*)$")


def sno_parts(s):
    m = re.match(r"(\d+)\s*([A-Z]*\d?)", s)
    return int(m.group(1)), m.group(2)


def follows_sno(prev, s):
    """S. No. s may follow prev: a higher number, or the same number with a later letter suffix."""
    if prev is None:
        return True
    (a, x), (b, y) = sno_parts(prev), sno_parts(s)
    return b > a or (b == a and (len(y), y) > (len(x), x))


def rows_from_lines(lines, max_indent=None, require_dot=False):
    """Read S. No. / HSN / description rows from layout lines. The first line of a row gives the column where the
    description starts; on continuation lines text left of that column is HSN when it looks like HSN."""
    rows = []
    indent0 = None
    for raw in lines:
        line = raw.replace("\f", "")
        if not line.strip() or re.fullmatch(r"\s*\d{1,3}\s*", line):      # blank or a page number
            continue
        if re.match(r"^\s*(?:\(\d\)\s*){2,}$", line) or re.match(r"^\s*S\.\s*No\.", line) or \
                "Description of Goods" in line or "Description of goods" in line or \
                re.match(r"^\s*(?:S\.|No\.)?\s*(?:Chapter\s*/|Heading\s*/|heading\s*/|Sub-heading\s*/|"
                         r"Tariff item|item|heading/Tariff item)[\w\s/-]*$", line):
            continue                                                        # the table's header, repeated per page
        m = ROW_RE.match(line)
        ok = False
        if m:
            ind = len(m.group(1))
            lim = max_indent if max_indent is not None else (indent0 + 4 if indent0 is not None else 12)
            sno = m.group(2).replace(" ", "")
            prev = rows[-1]["sno"] if rows else None
            if ind <= lim and (m.group(3) or not require_dot) and follows_sno(prev, sno):
                rest_off = m.start(4)
                hsn, desc, off = split_hsn(m.group(4))
                # a row whose HSN is printed on its second line (vertically centred): the next number, with a dot
                if hsn or (desc and m.group(3) and prev and sno_parts(sno)[0] == sno_parts(prev)[0] + 1):
                    ok = True
        if ok:
            if indent0 is None:
                indent0 = len(m.group(1))
            dcol = rest_off + off if off is not None else None
            rows.append({"sno": sno, "hsn": hsn, "description": desc, "_dcol": dcol})
            continue
        if not rows:
            continue
        r = rows[-1]
        s = line.rstrip()
        msl = re.match(r"^(\s*)([A-Z]{1,2})\s{2,}\S", s)
        if msl and indent0 is not None and abs(len(msl.group(1)) - indent0) <= 3 and r["sno"].isdigit():
            r["sno"] += msl.group(2)                     # the serial number's letter printed on the next line
            s = " " * len(msl.group(0)[:-1]) + s[len(msl.group(0)) - 1:]
        first = len(s) - len(s.lstrip())
        dcol = r["_dcol"]
        if dcol is not None and first >= dcol - 2:
            r["description"] += " " + s.strip()
            continue
        if dcol is not None and len(s) > dcol:
            # split at the gap nearest the description column (columns often touch with one space)
            cands = [p for p in range(max(first + 1, dcol - 3), min(len(s) - 1, dcol + 3))
                     if s[p] == " " and s[p + 1] != " "]
            if cands:
                p = min(cands, key=lambda q: abs(q + 1 - dcol))
                left, right = s[:p].strip(), s[p:].strip()
                if hsn_like(left) or re.fullmatch(r"[\[\]\(\),\w\s]*", left) and hsn_like(left + " 0"):
                    r["hsn"] += " " + left
                    r["description"] += " " + right
                    continue
        parts = re.split(r"\s{2,}", s.strip(), maxsplit=1)
        if hsn_like(parts[0]) and (len(parts) == 2 or dcol is None or len(s) < dcol):
            r["hsn"] += " " + parts[0]
            if len(parts) == 2:
                r["description"] += " " + parts[1]
                if dcol is None:
                    r["_dcol"] = s.find(parts[1])
        else:
            r["description"] += " " + s.strip()
    for r in rows:
        r.pop("_dcol", None)
        r["hsn"] = norm_space(r["hsn"])
        r["description"] = norm_space(r["description"])
    return rows


def norm_space(s):
    return re.sub(r"\s+", " ", s or "").strip()


def schedule_blocks(text, rates):
    """Split a rate notification's layout text into {schedule: [lines]} (Lists and Explanations dropped)."""
    out, sched, skip = {}, None, False
    for line in text.splitlines():
        ms = re.match(r"^\s*Schedule\s+([IVX]+)\s*[-–—]\s*([\d.]+)\s*%", line)
        if ms and ms.group(1) in rates:
            sched, skip = ms.group(1), False
            out.setdefault(sched, [])
            continue
        if re.match(r"^\s*List\s+\d+\s*\[", line) or re.match(r"^\s{0,3}Explanation", line) or \
                re.match(r"^\s*(?:ANNEXURE|Annexure)\b", line):
            skip = True
            continue
        if sched and not skip:
            out[sched].append(line)
    return out


def load_base1(notifs):
    base = json.load(open(BUILD / "gst-rates.json"))
    rows = base["rows"]
    text = pdf_text(notifs[BASE1]["file"])
    blocks = schedule_blocks(text, RATES[BASE1])
    reread = {(sc, r["sno"]): r for sc, lines in blocks.items() for r in rows_from_lines(lines, require_dot=True)}
    out, n_reread, same_hsn, same_desc, differ = [], 0, 0, 0, []
    for r in rows:
        k = (r["schedule"], r["sno"])
        rr = reread.get(k)
        if rr:
            n_reread += 1
            hsn, desc = rr["hsn"], rr["description"]
            same_hsn += norm_space(r["hsn"]) == hsn
            same_desc += norm_space(r["description"]) == desc
            if norm_space(r["hsn"]) != hsn and not r.get("hsn_multiline"):
                differ.append({"schedule": k[0], "sno": k[1], "gst_rates_json": r["hsn"], "pdf": hsn})
        else:
            hsn, desc = norm_space(r["hsn"]), norm_space(r["description"])
        out.append({"schedule": r["schedule"], "sno": r["sno"], "hsn": hsn, "description": desc,
                    "cgst_rate": r["cgst_rate"]})
    known = {(r["schedule"], r["sno"]) for r in rows}
    for k in sorted(set(reread) - known, key=lambda k: (k[0], sno_parts(k[1]))):
        rr = reread[k]
        out.append({"schedule": k[0], "sno": k[1], "hsn": rr["hsn"], "description": rr["description"],
                    "cgst_rate": RATES[BASE1][k[0]], "added_from_pdf": True})
    check = {"rows": len(out), "keys_and_rates_from": "build/gst-rates.json",
             "text_from": "the PDF read again column by column (the 38 hsn_multiline rows among them)",
             "rows_read_again": n_reread, "multiline_rows": sum(1 for r in rows if r.get("hsn_multiline")),
             "hsn_same_as_gst_rates_json": same_hsn, "description_same_as_gst_rates_json": same_desc,
             "hsn_differs_not_multiline": differ,
             "rows_in_pdf_not_in_json": sorted("|".join(k) for k in set(reread) - {(r["schedule"], r["sno"]) for r in rows})}
    return out, check


def load_base2(notifs):
    text = pdf_text(notifs[BASE2]["file"])
    blocks = schedule_blocks(text, RATES[BASE2])
    out, check = [], {}
    for sc, lines in blocks.items():
        rows = rows_from_lines(lines, require_dot=True)
        nums = [int(re.match(r"\d+", r["sno"]).group()) for r in rows if r["sno"].isdigit()]
        last = max(nums) if nums else 0
        check[sc] = {"rows": len(rows), "last": last,
                     "missing": sorted(set(range(1, last + 1)) - set(nums)),
                     "repeated": sorted({n for n in nums if nums.count(n) > 1})}
        for r in rows:
            out.append({"schedule": sc, "sno": r["sno"], "hsn": r["hsn"], "description": r["description"]})
    return out, check


# ------------------------------------------------------------------ collapsed text with a map back to layout

def collapse(text):
    out, idx, prev_space = [], [], True
    for i, ch in enumerate(text):
        if ch.isspace():
            if not prev_space:
                out.append(" ")
                idx.append(i)
            prev_space = True
        else:
            out.append(ch)
            idx.append(i)
            prev_space = False
    idx.append(len(text))
    return "".join(out), idx


QUOTE_END = re.compile(r"\s*[;.,]?\s*(?:\((?:[a-z]{1,2}|[ivxlc]+|[A-Z])\)\s|[A-Za-z]\.\s+(?:in|after)\s|\d\.\s+This\s|\[F|"
                       r",?\s*shall\s+be\s)")


UNCLOSED_END = re.compile(r"\]?\s*,?\s*shall\s+be\s+(?:substituted|inserted|omitted|added)\s*[;.]\s*"
                          r"(?:\((?:[a-z]{1,2}|[ivxlc]+|[A-Z])\)\s|[A-Za-z]\.\s+(?:in|after)\s|\d\.\s+This\s|\[F|$)")


def find_quotes(s):
    """Top-level quoted spans [(start, end)] (end exclusive, quote marks excluded) in collapsed text."""
    spans, i, n = [], 0, len(s)
    while i < n:
        ch = s[i]
        opener = None
        if ch == "“":
            opener, closer = "“", "”"
        elif ch == "‘" and i + 1 < n and not s[i + 1].isspace():
            opener, closer = "‘", "’"
        elif ch == '"':
            opener, closer = '"', '"'
        if not opener:
            i += 1
            continue
        depth, j = 1, i + 1
        while j < n:
            c = s[j]
            if c in "”’" and depth > 1 and QUOTE_END.match(s, j + 1):
                break                                   # a stray opening quote inside: the clause ends here
            if depth == 1 and opener != "‘" and c in " ]" and UNCLOSED_END.match(s, j):
                break                                   # the closing quote was never printed
            if opener == "“":
                if c == "“":
                    depth += 1
                elif c == "”" or (c == '"' and depth == 1 and QUOTE_END.match(s, j + 1)):
                    depth -= 1
            elif opener == "‘":
                if c == "‘" and j + 1 < n and not s[j + 1].isspace():
                    depth += 1
                elif c == "’" and (j + 1 == n or s[j + 1] in " ;,.:)\"”") and not (s[j - 1].isalpha() and j + 1 < n and
                                                                               s[j + 1] == " " and s[j - 1] == "s"):
                    depth -= 1
            else:
                if c in '"”':
                    depth -= 1
            if depth == 0:
                break
            j += 1
        spans.append((i + 1, j))
        i = j + 1
    return spans


# ------------------------------------------------------------------ reading an amending notification

SN = r"(?:serial\s+numbers?|S\.\s*Nos?\.?|Sl\.\s*Nos?\.?|S\s*No\.?|entry\s+at\s+S\.\s*No\.?|serial\s+no\.?)"
SNO = r"\d{1,3}(?:\s?[A-Z]{1,3}\d?)?(?![\w])"
LIST = rf"{SNO}(?:(?:\s*(?:,|and|to|&)\s*|\s+(?=\d)){SNO})*"


def sno_list(s):
    s = s.replace("&", " and ")

    def expand(m):
        a, x, b, y = int(m.group(1)), m.group(2), int(m.group(3)), m.group(4)
        if x and y and a == b:
            return ", ".join(f"{a}{chr(c)}" for c in range(ord(x), ord(y) + 1))
        if not x and not y:
            return ", ".join(str(i) for i in range(a, b + 1))
        return m.group(0)
    s = re.sub(r"(\d+)([A-Z]?)\s*to\s*(\d+)([A-Z]?)\b", expand, s)
    out = []
    parts = re.split(r"\s*,\s*|\s+and\s+|\s+(?=\d)", s.strip())
    i = 0
    while i < len(parts):
        p = parts[i].strip()
        i += 1
        if not p:
            continue
        if p == "to" or p.endswith(" to"):
            continue
        mr = re.fullmatch(r"(\d+)\s*to\s*(\d+)", p)
        ml = re.fullmatch(r"(\d+)([A-Z])\s*to\s*(\d+)([A-Z])", p)
        if mr:
            out += [str(x) for x in range(int(mr.group(1)), int(mr.group(2)) + 1)]
        elif ml and ml.group(1) == ml.group(3):
            out += [ml.group(1) + chr(c) for c in range(ord(ml.group(2)), ord(ml.group(4)) + 1)]
        else:
            out.append(p.replace(" ", ""))
    return out


def operative(text):
    """The operative part of an amending notification, as collapsed text plus the index map."""
    c, idx = collapse(text)
    m = re.search(r"In the said notification", c, re.I)
    if m:
        a = m.start()
    else:
        ms = list(re.finditer(r"namely\s*[:;]?\s*[-–—]*", c[:6000]))
        a = ms[0].end() if ms else 0
    e = re.search(r"\s(?:\d\.\s*)?This notification shall come into force|\[\s*F\.\s*No|\[F\.No|\bNote\s*:?\s*-", c[a:])
    b = a + e.start() if e else len(c)
    return c, idx, a, b


def effective(notif, ctext):
    m = re.search(r"(?:come into force|take effect)[^.]{0,40}?(?:with effect\s+)?(?:from|on)\s+(?:the\s+)?"
                  r"(\d{1,2}\s*(?:st|nd|rd|th)?\s*(?:(?:day\s+)?of\s+)?[A-Za-z]+,?\s*\d{4})", ctext, re.I)
    if m:
        d = parse_day(m.group(1))
        if d:
            return d, "stated commencement (\"shall come into force\")"
    if re.search(r"come into force with immediate effect", ctext, re.I):
        return date.fromisoformat(notif["date"]), "date of issue (\"with immediate effect\")"
    return date.fromisoformat(notif["date"]), "date of issue (no commencement stated)"


CLAUSE_SPLIT = re.compile(r"(?<![\w(])\(\s*(?:[a-z]{1,2}|[ivxlc]{1,7}|[A-Z])\s*\)\s?(?=\s*(?:in|for|after|before|against|"
                          r"serial|S\.|Sl\.|the|at|under|omit|insert|after|[A-Z]))|(?<=[\s;,])[A-Za-z]\.\s+(?=(?:in|after)\s+(?:the\s+)?Schedule)")


def mask_quotes(seg, quotes, base):
    """Replace quoted text by placeholders Q<n> so clause patterns see only the instruction words."""
    out, last, keep = [], 0, []
    for (qa, qb) in quotes:
        if qa - 1 < base or qb > base + len(seg):
            continue
        out.append(seg[last:qa - 1 - base])
        out.append(f" Q{len(keep)} ")
        keep.append((qa, qb))
        last = qb + 1 - base
    out.append(seg[last:])
    return re.sub(r"[ ]+", " ", "".join(out)), keep


def read_amendment(nid, notif, target):
    """Clauses of an amending notification as a list of instructions with their context."""
    text = pdf_text(notif["file"])
    c, idx, a, b = operative(text)
    quotes = [(qa, qb) for (qa, qb) in find_quotes(c) if qa >= a and qa < b]
    # extend the end past a last quote that runs on
    if quotes and quotes[-1][1] > b:
        b = quotes[-1][1] + 1
    body = c[a:b]
    masked, keep = mask_quotes(body, quotes, a)
    qtext = [c[qa:qb] for qa, qb in keep]
    qlayout = [(idx[qa], idx[qb]) for qa, qb in keep]
    # clause boundaries over the masked text
    cuts = [0] + [m.start() for m in CLAUSE_SPLIT.finditer(masked)] + [len(masked)]
    clauses = [masked[cuts[i]:cuts[i + 1]].strip() for i in range(len(cuts) - 1)]
    return {"text": text, "collapsed": c, "clauses": [cl for cl in clauses if cl], "quotes": qtext,
            "qlayout": qlayout}


def quote_rows(text, span, collapsed_q, no_sno=False):
    """Rows of a quoted table, read from the layout lines the quote covers."""
    qa, qb = span
    ls = text.rfind("\n", 0, qa) + 1
    le = text.find("\n", qb)
    le = len(text) if le < 0 else le
    chunk = text[ls:le]
    # blank what lies before the opening quote and after the closing quote, keeping columns
    pre = qa - ls
    lines = chunk.split("\n")
    lines[0] = " " * pre + lines[0][pre:]
    tail = le - qb
    if tail > 0:
        lines[-1] = lines[-1][:len(lines[-1]) - tail]
    # the HSN column often runs on below the line that carries the closing quote
    rest = text[le + 1:].split("\n") if le < len(text) else []
    for l in rest[:6]:
        if not l.strip() or re.match(r"^\s*(?:\(\w+\)|[A-Za-z]\.\s|\d\.\s)", l) or not hsn_like(l.strip()):
            break
        lines.append(l)
    lines = [re.sub(r"[“”]", " ", l) for l in lines]
    if no_sno:
        # columns (2) and (3) without a serial number: give the first line a dummy one, keeping columns
        i0 = next((i for i, l in enumerate(lines) if l.strip()), 0)
        lines = ["0.  " + l if i == i0 else "    " + l for i, l in enumerate(lines)]
    rows = rows_from_lines(lines, max_indent=max(12, pre + 8))
    if not rows:
        # one-line quote such as “75A. 3605 00 10 All goods”
        m = re.match(rf"\s*({SNO})\.?\s+(.*)$", collapsed_q.strip(" ;.”"), re.S)
        if m:
            h, d, _ = split_hsn(m.group(2))
            if h:
                rows = [{"sno": m.group(1).replace(" ", ""), "hsn": norm_space(h), "description": norm_space(d)}]
    for r in rows:
        r["description"] = r["description"].rstrip(" ;").rstrip()
        r["description"] = re.sub(r"[”\"]\s*;?\s*$", "", r["description"]).strip()
    return rows


def loose(x):
    """A pattern for words X that ignores spacing (and, as a fallback, case)."""
    chars = [c for c in nq(x) if not c.isspace()]
    return r"\s*".join(re.escape(c) for c in chars)


def find_once(cur, x):
    """Spans where words X occur in cur, ignoring spacing; if none, ignoring case too. Returns (spans, how)."""
    if not x:
        return [], "exact"
    spans = [m.span() for m in re.finditer(loose(x), cur)]
    if spans:
        return spans, "exact" if x in cur else "ignoring spacing"
    spans = [m.span() for m in re.finditer(loose(x), cur, re.I)]
    return spans, "ignoring case"


def nq(s):
    """Normalise text for matching words inside an entry."""
    s = s.replace("‘", "'").replace("’", "'").replace("“", '"').replace("”", '"').replace("–", "-").replace("—", "-")
    s = re.sub(r"\s*-\s*", "-", s)
    s = re.sub(r"\s+", " ", s)
    s = re.sub(r"\s+([,;:.)\]])", r"\1", s)
    s = re.sub(r"([(\[])\s+", r"\1", s)
    return s.strip()


def clean_q(s):
    s = s.strip()
    s = re.sub(r"^[,\s]+", lambda m: m.group(0).replace(" ", ""), s) if s.startswith(",") else s
    return norm_space(s)


# ------------------------------------------------------------------ the state and its history

def sort_key(k):
    base, sc, sno = k
    m = re.match(r"(\d+)(.*)", sno)
    roman = {"I": 1, "II": 2, "III": 3, "IV": 4, "V": 5, "VI": 6, "VII": 7}
    return (base, roman.get(sc, 9), int(m.group(1)) if m else 0, m.group(2) if m else sno)


class History:
    def __init__(self):
        self.rows = {}        # key -> list of versions
        self.current = {}     # key -> current version dict (or absent)

    def start(self, key, base, sched, hsn, desc, d, by, clause, basis):
        self._close(key, d)
        v = {"from": iso(d), "to": None, "schedule": sched, "cgst_rate": RATES[base][sched], "hsn": hsn,
             "description": desc, "by": by, "clause": clause, "date_basis": basis}
        vs = self.rows.setdefault(key, [])
        if vs and vs[-1]["from"] == v["from"] and vs[-1]["to"] == iso(d - timedelta(days=1)):
            # a version that never took effect (two amendments on one day): replace it, keep the trail
            old = vs.pop()
            v["also_by"] = old.get("also_by", []) + [old["by"]] if old["by"] != by else old.get("also_by", [])
        vs.append(v)
        self.current[key] = v

    def _close(self, key, d):
        v = self.current.pop(key, None)
        if v:
            v["to"] = iso(d - timedelta(days=1))

    def end(self, key, d):
        self._close(key, d)

    def live(self, base, sched=None):
        return [k for k in self.current if k[0] == base and (sched is None or k[1] == sched)]


WORDS = r"(?:words?|figures?|letters?|brackets?|bracket|expression|symbols?|comma|portion|item|entry)"
QW = rf"(?:the\s+)?(?:[\w,\s]*?){WORDS}[\w,\s]*?\s*,?\s*"        # "the words, figures and brackets, "
ADDED = r"shall\s+be\s+(?:inserted|added)"

TEXT_OPS = [
    # for the portion beginning with the words X and ending with the words Y, the words Z shall be substituted
    (re.compile(rf"for\s+the\s+portion\s+beginning\s+with\s+{QW}Q(\d+)\s*,?\s*and\s+ending\s+with\s+{QW}Q(\d+)\s*,?\s*"
                rf"{QW}Q(\d+)\s*,?\s*shall\s+be\s+substituted", re.I), "portion"),
    # for the words X, the words Y shall be substituted   /  (corrigendum) for X, read Y
    (re.compile(rf"for\s+{QW}Q(\d+)\s*,?\s*(?:occurring\s+[\w\s]+?,?\s*)?{QW}Q(\d+)\s*,?\s*shall\s+be\s+substituted", re.I),
     "replace"),
    (re.compile(r"for\s+Q(\d+)\s*,?\s*read\s+Q(\d+)", re.I), "replace"),
    # after the words X, the words Y shall be inserted (or added)
    (re.compile(rf"(after|before)\s+{QW}Q(\d+)\s*,?\s*{QW}Q(\d+)\s*,?\s*{ADDED}", re.I), "insert"),
    (re.compile(r"(after|before)\s+Q(\d+)\s*,?\s*insert\s+Q(\d+)", re.I), "insert"),
    # the words X shall be inserted at the end / at the end, the words X shall be inserted
    (re.compile(rf"(?:at\s+the\s+end\s*,?\s*)?{QW}Q(\d+)\s*,?\s*{ADDED}\s+at\s+the\s+end|at\s+the\s+end\s*,?\s*{QW}Q(\d+)\s*,?\s*"
                rf"{ADDED}", re.I), "append"),
    # the words X shall be omitted  /  (corrigendum) omit X
    (re.compile(rf"{QW}Q(\d+)\s*,?\s*(?:occurring\s+[\w\s]+?,?\s*)?shall\s+be\s+omitted", re.I), "omit"),
    (re.compile(r"\bomit\s+(?:the\s+words?\s+)?Q(\d+)", re.I), "omit"),
]


def apply_notification(H, nid, notif, base, unapplied, applied, log, d, basis, corrigendum=False):
    am = read_amendment(nid, notif, base)
    Q, QL, text = am["quotes"], am["qlayout"], am["text"]
    ctx = {"sched": None, "snos": None, "col": None, "nonrow": None}
    n_before = len(applied)

    def un(clause, why):
        unapplied.append({"by": nid, "effective": iso(d), "instruction": restore(clause, Q), "reason": why})

    def key(sno):
        return (base, ctx["sched"], sno)

    def rows_of(head, start=0):
        rows = []
        for qi in [int(x) for x in re.findall(r"Q(\d+)", head[start:])]:
            rows += quote_rows(text, QL[qi], Q[qi])
        return rows

    def put(k, hsn, desc, cl, op):
        H.start(k, base, k[1], hsn, desc, d, nid, restore(cl, Q)[:400], basis)
        applied.append({"by": nid, "op": op, "key": list(k)})

    def do(cl):
        head = cl
        # ---- context: Schedule; List / Explanation / Annexure / opening paragraph; serial numbers; column
        msc = list(re.finditer(r"Schedule\s*[-–—]?\s*([IVX]+)\b(?:\s*[-–—]\s*[\d.]+\s*%)?", head))
        msc = [m for m in msc if not re.match(r"\s+of\s+(?:the\s+)?notification|\s+to\s+the\s+Customs", head[m.end():])
               and not re.search(r"(?:covered\s+in|mentioned\s+against|of)\s+(?:S(?:l)?\.\s*No\.\s*[\w]+\s+(?:in|of)\s+)?$",
                                 head[max(0, m.start() - 40):m.start()], re.I)]
        if msc and re.match(r"\s*(?:In\s+the\s+said\s+notification\s*,?\s*[-–]?\s*)?(?:\([\w]+\)|[A-Za-z]\.)?\s*"
                            r"(?:in|after|against)\s+(?:the\s+)?Schedule", head, re.I):
            ctx.update(sched=msc[0].group(1), snos=None, col=None, nonrow=None)
        mnon = re.search(r"\b(?:in|to|after)\s+(?:the\s+)?(List(?:\s+No\.)?\s+\d+|[Ee]xplanation|ANNEXURE|Annexure|"
                         r"opening\s+paragraph|clause\s*\([ivx]+\)|paragraph\s+\d+|Table)\b", head)
        if mnon and not re.search(r"column\s*\(\d\)", head[:mnon.start()]) and \
                not re.search(rf"(?:in|against|for)\s+{SN}\s*{SNO}", head[:mnon.start()]):
            ctx["nonrow"] = mnon.group(1)
        mcol = re.search(r"columns?\s*(?:no\.?\s*)?\(?\s*(\d)\b\s*\)?", head)

        # ---- a whole Schedule omitted
        mws = re.search(r"(?:^|\s)the\s+Schedule\s+([IVX]+)\s*(?:[-–—]\s*[\d.]+\s*%)?\s*,?\s*and\s+the\s+entries\s+"
                        r"relating\s+thereto\s+shall\s+be\s+omitted", head)
        if mws:
            ctx["sched"] = mws.group(1)
            ks = H.live(base, mws.group(1))
            for k in ks:
                H.end(k, d)
            applied.append({"by": nid, "op": "omit_schedule", "schedule": mws.group(1), "rows": len(ks)})
            return

        # ---- a new Schedule inserted
        mns = re.search(r"after\s+(?:the\s+)?Schedule\s+([IVX]+)\b.*?following.*?inserted.*?Q(\d+)", head, re.S)
        if mns and re.match(r"\s*Schedule\s+([IVX]+)\s*[-–—]\s*([\d.]+)\s*%", Q[int(mns.group(2))]):
            qi = int(mns.group(2))
            mh = re.match(r"\s*Schedule\s+([IVX]+)\s*[-–—]\s*([\d.]+)\s*%", Q[qi])
            new_sc = mh.group(1)
            if H.live(base, new_sc) or new_sc in RATES[base] and RATES[base][new_sc] != mh.group(2) + "%":
                un(cl, f"Schedule {new_sc} already exists")
                return
            RATES[base][new_sc] = mh.group(2) + "%"
            ctx.update(sched=new_sc, snos=None, col=None, nonrow=None)
            rows = quote_rows(text, QL[qi], Q[qi])
            if not rows:
                un(cl, "could not read the rows of the new Schedule")
                return
            for r in rows:
                put(key(r["sno"]), r["hsn"], r["description"], cl, "insert_schedule")
            return

        if ctx["nonrow"]:
            if re.search(r"shall\s+be\s+(?:substituted|inserted|omitted|added)|\bread\b|\bomit\b|\binsert\b", head):
                un(cl, f"amends {ctx['nonrow']}, not a row of a Schedule")
            return
        if not re.search(r"shall\s+be\s+(?:substituted|inserted|omitted|added|re-?numbered)|\bread\b|\bomit\b|\binsert\b",
                         head):
            msn = re.search(rf"(?:against|in|for)\s+(?:the\s+)?{SN}\s*({LIST})", head, re.I)
            if msn:
                ctx["snos"], ctx["col"] = sno_list(msn.group(1)), None
            if mcol:
                ctx["col"] = mcol.group(1)
            return
        if not ctx["sched"]:
            un(cl, "no Schedule in context")
            return

        REL = r"(?:the\s+)?(?:corresponding\s+)?entr(?:y|ies)\s+(?:relat(?:ing|ed)\s+thereto|thereof)"
        # ---- renumbering, then insertion before the renumbered entry
        mrn = re.search(rf"{SN}\s*({SNO})\s+shall\s+be\s+re-?numbered\s+as\s+{SN}\s*({SNO})", head, re.I)
        if mrn:
            a, b = mrn.group(1).replace(" ", ""), mrn.group(2).replace(" ", "")
            v = H.current.get(key(a))
            if not v or key(b) in H.current:
                un(cl, f"cannot renumber S. No. {a} as {b} in Schedule {ctx['sched']}")
                return
            H.end(key(a), d)
            put(key(b), v["hsn"], v["description"], cl, "renumber")
            H.rows[key(b)][-1]["renumbered_from"] = a

        # ---- insertion of serial numbers
        mi = re.search(rf"(after|before)\s+{SN}\s*({SNO})\.?\s*(?:as\s+so\s+re-?numbered\s*)?(?:in\s+column\s*\(1\)\s*)?,?\s*"
                       rf"(?:and\s+{REL})?\s*,?\s*(?:the\s+)?following.*?(inserted|substituted)", head, re.I | re.S)
        mi_for = re.search(rf"for\s+{SN}\s*({LIST})\s*,?\s*and\s+{REL}\s*,?\s*(?:the\s+)?following.*?inserted", head, re.I | re.S)
        if mi and mi.group(3) == "substituted" or mi_for:
            un(cl, "the instruction mixes 'after/for S. No.' with 'inserted/substituted'; not applied")
            return
        if mi:
            rows = rows_of(head, mi.start())
            if not rows:
                un(cl, "could not read the inserted rows")
                return
            for r in rows:
                k = key(r["sno"])
                if k in H.current:
                    un(cl, f"S. No. {r['sno']} to be inserted is already in force in Schedule {ctx['sched']}")
                    continue
                put(k, r["hsn"], r["description"], cl, "insert")
            if H.current.get(key(mi.group(2).replace(" ", ""))) is None:
                applied[-1]["note"] = f"anchor S. No. {mi.group(2)} not in force"
            return

        # ---- substitution of serial numbers and entries
        ms = re.search(rf"for\s+{SN}\s*({LIST})\s*(?:in\s+column\s*\(1\)\s*)?,?\s*and\s+{REL}\s*,?\s*(?:the\s+)?following.*?"
                       rf"substituted", head, re.I | re.S)
        if ms:
            olds = sno_list(ms.group(1))
            rows = rows_of(head, ms.start())
            if not rows:
                un(cl, "could not read the substituted rows")
                return
            missing = [x for x in olds if key(x) not in H.current]
            if missing:
                un(cl, f"S. No. {', '.join(missing)} not in force in Schedule {ctx['sched']}")
                return
            new = {r["sno"] for r in rows}
            clash = [r["sno"] for r in rows if r["sno"] not in olds and key(r["sno"]) in H.current]
            if clash:
                un(cl, f"substituted S. No. {', '.join(clash)} already in force in Schedule {ctx['sched']}")
                return
            for x in olds:
                if x not in new:
                    H.end(key(x), d)
                    applied.append({"by": nid, "op": "omit_by_substitution", "key": list(key(x))})
            for r in rows:
                put(key(r["sno"]), r["hsn"], r["description"], cl, "substitute_row")
            return

        # ---- omission of serial numbers
        mo = re.search(rf"{SN}\s*({LIST})\s*(?:in\s+column\s*\(1\)\s*)?,?\s*and\s+{REL}\s*,?\s*shall\s+be\s+omitted", head, re.I)
        if mo:
            olds = sno_list(mo.group(1))
            missing = [x for x in olds if key(x) not in H.current]
            for x in olds:
                if key(x) in H.current:
                    H.end(key(x), d)
                    applied.append({"by": nid, "op": "omit", "key": list(key(x))})
            if missing:
                un(cl, f"S. No. {', '.join(missing)} to be omitted not in force in Schedule {ctx['sched']}")
            return

        # ---- operations inside an entry
        msn = re.search(rf"(?:against|in|for)\s+(?:the\s+)?{SN}\s*({LIST})", head, re.I)
        if msn:
            ctx["snos"], ctx["col"] = sno_list(msn.group(1)), None
        if mcol:
            ctx["col"] = mcol.group(1)
        if not ctx["snos"]:
            un(cl, "no serial number in context")
            return
        targets = []
        for x in ctx["snos"]:
            if key(x) in H.current:
                targets.append(key(x))
            else:
                un(cl, f"S. No. {x} not in force in Schedule {ctx['sched']}")
        if not targets:
            return

        # entries in columns (2) and (3) together
        mboth = re.search(r"for\s+(?:the\s+)?entr(?:y|ies)\s+in\s+columns\s*\(\s*2\s*\)\s*and\s*\(\s*3\s*\).*?substituted.*?Q(\d+)",
                          head, re.I | re.S)
        if mboth:
            qi = int(mboth.group(1))
            rows = quote_rows(text, QL[qi], Q[qi], no_sno=True)
            if len(rows) != 1 or not rows[0]["hsn"] or not rows[0]["description"]:
                un(cl, "could not read the two substituted columns")
                return
            for k in targets:
                put(k, rows[0]["hsn"], rows[0]["description"], cl, "substitute_columns_2_3")
            return

        # a whole column
        mcs = re.search(r"for\s+the\s+entr(?:y|ies)\s*(?:in\s+column\s*\(\s*(\d)\s*\))?\s*,?\s*(?:in\s+column\s*\(\s*\d\s*\)\s*,?\s*)?"
                        r"the\s+following\s+(?:entr(?:y|ies)\s+)?shall\s+be\s+substituted.*?Q(\d+)|"
                        r"for\s+the\s+entr(?:y|ies)\s*(?:in\s+column\s*(?:no\.?\s*)?\(?\s*(\d)\b\s*\)?)?\s*,?\s*the\s+"
                        r"(?:entr(?:y|ies)\s*,?\s*)?Q(\d+)\s*,?\s*shall\s+be\s+substituted|"
                        r"for\s+the\s+entry\s+Q(\d+)\s+in\s+column\s*\(\s*(\d)\s*\)\s*,?\s*the\s+entry\s+Q(\d+)\s*,?\s*shall\s+be\s+"
                        r"substituted", head, re.I | re.S)
        if mcs:
            if mcs.group(5):
                col, qi, old = mcs.group(6), int(mcs.group(7)), nq(Q[int(mcs.group(5))])
            else:
                col, qi, old = mcs.group(1) or mcs.group(3) or ctx["col"], int(mcs.group(2) or mcs.group(4)), None
            if col not in ("2", "3"):
                un(cl, "column to substitute not stated")
                return
            val = re.sub(r"[”\"]$", "", clean_q(Q[qi]).rstrip(";").strip()).strip()
            for k in targets:
                v = H.current[k]
                if old is not None and nq(v["hsn" if col == "2" else "description"]) != old:
                    un(cl, f"column ({col}) of S. No. {k[2]} is not “{old}”")
                    continue
                hsn, desc = (val, v["description"]) if col == "2" else (v["hsn"], val)
                put(k, hsn, desc, cl, f"substitute_column_{col}")
            return

        if re.search(r"\bExplanation\b|\bproviso\b|\bafter\s+item\b|\bsub-item\b|\bafter\s+entry\s*\(", head):
            un(cl, "changes an Explanation, item or proviso inside an entry")
            return

        done = False
        for rx, kind in TEXT_OPS:
            for m in rx.finditer(head):
                done = True
                g = [int(x) if x and x.isdigit() else x for x in m.groups()]
                for k in targets:
                    v = H.current[k]
                    cols = [ctx["col"]] if ctx["col"] in ("2", "3") else ["2", "3"]
                    cur = {c: nq(v["hsn"] if c == "2" else v["description"]) for c in cols}
                    how = "exact"
                    if kind == "portion":
                        x1, x2, y = nq(Q[g[0]]), nq(Q[g[1]]), nq(Q[g[2]])
                        found = []
                        for c in cols:
                            s1, h1 = find_once(cur[c], x1)
                            s2, h2 = find_once(cur[c], x2)
                            if len(s1) == 1 and len(s2) == 1 and s1[0][0] <= s2[0][0]:
                                found.append((c, (s1[0][0], s2[0][1])))
                                how = h1 if h1 != "exact" else h2
                    elif kind == "append":
                        y = nq(Q[g[0] if g[0] is not None else g[1]])
                        if len(cols) != 1:
                            un(cl, "column not stated for words added at the end")
                            continue
                        found = [(cols[0], (len(cur[cols[0]]), len(cur[cols[0]])))]
                    else:
                        if kind == "replace":
                            x, y = nq(Q[g[0]]), nq(Q[g[1]])
                        elif kind == "insert":
                            x, y = nq(Q[g[1]]), nq(Q[g[2]])
                        else:
                            x, y = nq(Q[g[0]]), ""
                        found, many = [], []
                        for c in cols:
                            sp, h = find_once(cur[c], x)
                            if len(sp) == 1:
                                found.append((c, sp[0]))
                                how = h
                            elif len(sp) > 1:
                                many.append(c)
                        if many:
                            un(cl, f"words “{x}” occur more than once in column ({many[0]}) of S. No. {k[2]} of Schedule {k[1]}")
                            continue
                    if len(found) != 1:
                        what = f"“{x1}” … “{x2}”" if kind == "portion" else f"“{x}”"
                        where = f"column ({cols[0]})" if len(cols) == 1 else "the entry"
                        un(cl, f"words {what} not found once in {where} of S. No. {k[2]} of Schedule {k[1]} as it stood"
                               + (" (found in both columns)" if len(found) > 1 else ""))
                        continue
                    c, (sa, sb) = found[0]
                    s0 = cur[c]
                    if kind in ("portion", "replace", "omit"):
                        new = s0[:sa] + y + s0[sb:]
                    elif kind == "insert":
                        sep = "" if y[:1] in ",;.)" else " "
                        new = s0[:sb] + sep + y + s0[sb:] if g[0].lower() == "after" else s0[:sa] + y + " " + s0[sa:]
                    else:
                        sep = "" if y[:1] in ",;.)" else " "
                        new = s0 + sep + y
                    new = norm_space(re.sub(r"\s+([,;.\]])", r"\1", new))
                    hsn, desc = (new, v["description"]) if c == "2" else (v["hsn"], new)
                    put(k, hsn, desc, cl, f"words_{kind}_column_{c}")
                    if len(cols) > 1:
                        H.rows[k][-1]["column_found_by_words"] = c
                    if how != "exact":
                        H.rows[k][-1]["words_matched"] = how
            if done:
                break
        if not done:
            un(cl, "instruction not in a form applied mechanically")
    for cl in am["clauses"]:
        n_a, n_u = len(applied), len(unapplied)
        do(cl)
        if len(applied) == n_a and len(unapplied) == n_u and \
                re.search(r"shall\s+be\s+(?:substituted|inserted|omitted|added|re-?numbered)|\bread\b|\bomit\b|\binsert\b", cl) \
                and not re.search(r"^\W*(?:\(\w+\)|[A-Za-z]\.)?\s*(?:in|In)\s+(?:the\s+)?(?:said\s+notification|Schedule)[^Q]*$", cl):
            un(cl, "instruction had no effect (not recognised)")
    log.append({"id": nid, "date": notif["date"], "effective": iso(d), "date_basis": basis,
                "applied": len(applied) - n_before, "clauses": len(am["clauses"]), "corrigendum": corrigendum})


def restore(s, Q):
    return re.sub(r"\bQ(\d+)\b", lambda m: "“" + Q[int(m.group(1))] + "”" if int(m.group(1)) < len(Q) else m.group(0), s)


# ------------------------------------------------------------------ corrigenda

def corrigendum_effective(n):
    return date.fromisoformat(n["date"]), "date of issue (corrigendum; no commencement stated)"


def page_line_corrigendum(nid, n, base, unapplied):
    """A corrigendum that points at Gazette page and line numbers cannot be located in the schedule: list it."""
    t = norm_space(pdf_text(n["file"]))
    body = t[t.find(",-") + 2:] if ",-" in t else t
    body = re.split(r"\[\s*F\s*\.?\s*No", body)[0]
    items = re.split(r"\s(?=\((?:[ivxl]+)\)\s*at\s+page)|\s(?=[ivxl]+\.\s+at\s+page)", body)
    for it in items:
        it = it.strip()
        if re.search(r"at\s+page\s+\d+", it):
            unapplied.append({"by": nid, "effective": n["date"], "instruction": it,
                              "reason": "refers to a Gazette page and line, which the schedule as read does not carry"})
    return [it for it in items if not re.search(r"at\s+page\s+\d+", it)]


# ------------------------------------------------------------------ main

def main():
    notifs = {n["id"]: n for n in json.load(open(BUILD / "gst-notifications.json"))}
    b1 = notifs[BASE1]
    b2 = notifs.get(BASE2)

    # completeness of amended_by: every Central Tax (Rate) text that names 1/2017-Central Tax (Rate)
    scan = {BASE1: [], BASE2: []}
    rx = {BASE1: re.compile(r"(?<!\d)0?1\s*/\s*2017\s*[-–]\s*Central\s*Tax\s*\(\s*Rate\s*\)"),
          BASE2: re.compile(r"(?<!\d)0?9\s*/\s*2025\s*[-–]\s*Central\s*Tax\s*\(\s*Rate\s*\)")}
    texts = {}
    for nid, n in notifs.items():
        if n.get("type") != "Central Tax (Rate)" or not n.get("file") or nid in (BASE1, BASE2):
            continue
        t = norm_space(pdf_text(n["file"]))
        texts[nid] = t
        for b, r in rx.items():
            m = r.search(t)
            if not m:
                continue
            amends = re.search(r"(?:amendments?|amend)\s+(?:further\s+to\s+amend\s+)?in\s+the\s+notification.{0,250}?"
                               + r.pattern, t)
            corrects = nid.startswith("Corrigendum") and re.search(r"In the notification.{0,250}?" + r.pattern, t)
            scan[b].append({"id": nid, "amends": bool(amends or corrects)})
    completeness = {}
    for b in (BASE1, BASE2):
        listed = set(notifs[b].get("amended_by", []))
        found = {x["id"] for x in scan[b] if x["amends"] and not x["id"].startswith("Corrigendum")}
        corr = sorted(x["id"] for x in scan[b] if x["amends"] and x["id"].startswith("Corrigendum"))
        completeness[b] = {"amended_by_listed": len(listed), "amending_found_by_text_scan": len(found),
                           "listed_not_found": sorted(listed - found), "found_not_listed": sorted(found - listed),
                           "corrigenda": corr,
                           "mention_only": sorted(x["id"] for x in scan[b] if not x["amends"])}

    H = History()
    unapplied, applied, log, skipped = [], [], [], []

    # 1. the original Schedules
    base1_rows, base1_check = load_base1(notifs)
    d0 = date.fromisoformat("2017-07-01")
    for r in base1_rows:
        H.start((BASE1, r["schedule"], r["sno"]), BASE1, r["schedule"], r["hsn"], r["description"], d0, BASE1,
                "original Schedule", "date of commencement of the CGST rate schedules (1 July 2017); issued 28 June 2017")
    original = {k: dict(v) for k, v in H.current.items()}

    # 2. amendments and corrigenda of 1/2017, in order of issue
    def chain(b):
        ids = [i for i in notifs[b].get("amended_by", [])] + completeness[b]["found_not_listed"]
        ids += completeness[b]["corrigenda"]
        return sorted(set(ids), key=lambda i: (notifs[i]["date"], notifs[i].get("number") and int(notifs[i]["number"]) or 0))

    supersede = None
    if b2:
        _, b2_ctext, _, _ = (None, norm_space(pdf_text(b2["file"])), None, None)
        supersede = effective(b2, b2_ctext)

    for b in (BASE1, BASE2):
        if b == BASE2:
            if not b2:
                break
            d2, basis2 = supersede
            for k in list(H.current):
                if k[0] == BASE1:
                    H.end(k, d2)
            base2_rows, base2_check = load_base2(notifs)
            for r in base2_rows:
                H.start((BASE2, r["schedule"], r["sno"]), BASE2, r["schedule"], r["hsn"], r["description"], d2,
                        BASE2, f"Schedule {r['schedule']} of {BASE2} (supersedes {BASE1})", basis2)
        for nid in chain(b):
            n = notifs[nid]
            if nid.startswith("Corrigendum"):
                d, basis = corrigendum_effective(n)
                rest = page_line_corrigendum(nid, n, b, unapplied)
                if any(re.search(r"S\.\s*No", x) for x in rest):
                    apply_notification(H, nid, n, b, unapplied, applied, log, d, basis, corrigendum=True)
                else:
                    log.append({"id": nid, "date": n["date"], "effective": iso(d), "date_basis": basis, "applied": 0,
                                "corrigendum": True})
                continue
            ctext = texts.get(nid) or norm_space(pdf_text(n["file"]))
            d, basis = effective(n, ctext)
            if b == BASE1 and supersede and d >= supersede[0]:
                unapplied.append({"by": nid, "effective": iso(d), "instruction": "(whole notification)",
                                  "reason": f"takes effect after {BASE1} was superseded"})
                continue
            # an amending notification superseded or rescinded before it came into force never took effect
            gone = [(o, effective(notifs[o], texts.get(o) or norm_space(pdf_text(notifs[o]["file"]))))
                    for o in n.get("rescinded_by", []) + [x for x, m in notifs.items() if nid in (m.get("supersedes") or [])]
                    if o in notifs and notifs[o].get("file")]
            gone = [(o, e) for o, e in gone if e[0] <= d]
            if gone:
                o, (e, _) = gone[0]
                log.append({"id": nid, "date": n["date"], "effective": iso(d), "date_basis": basis, "applied": 0,
                            "superseded_before_commencement_by": o, "superseding_effective": iso(e)})
                skipped.append({"id": nid, "stated_commencement": iso(d), "superseded_by": o, "from": iso(e)})
                continue
            apply_notification(H, nid, n, b, unapplied, applied, log, d, basis)

    # 3. checks
    def on(day):
        out = {}
        for k, vs in H.rows.items():
            for v in vs:
                if v["from"] <= day and (v["to"] is None or v["to"] >= day):
                    out[k] = v
        return out

    # on 1 July 2017 every row equals the original, except rows changed by an amendment in force that very day
    day1 = on("2017-07-01")
    same, changed = 0, []
    for k in set(original) | set(day1):
        o, v = original.get(k), day1.get(k)
        if o and v and (o["hsn"], o["description"], o["cgst_rate"]) == (v["hsn"], v["description"], v["cgst_rate"]):
            same += 1
        else:
            changed.append({"key": "|".join(k), "by": v["by"] if v else None, "original": bool(o),
                            "in_force_on_1_july": bool(v)})
    leaks = [c for c in changed if c["by"] not in (BASE1, None) and
             not any(x["id"] == c["by"] and x["effective"] == "2017-07-01" for x in log)]
    leaks += [c for c in changed if c["by"] is None and
              not any(a.get("key") == c["key"].split("|") and a["by"] in
                      [x["id"] for x in log if x["effective"] == "2017-07-01"] for a in applied)]
    july = {"original_rows": len(original), "equal_on_1_july_2017": same,
            "differ": changed, "differences_not_explained_by_an_amendment_in_force_on_1_july": leaks,
            "ok": not leaks}

    def tokens(hsn):
        h = re.sub(r"[\[(](?:other\s+than|except|excluding)[^\])]*[\])]", " ", hsn or "", flags=re.I)
        return [t.replace(" ", "") for t in re.findall(r"(?<!\d)\d{2,4}(?:\s\d{2}){0,3}(?!\d)", h)]

    def covers(hsn, code):
        return any(code.startswith(t) or t.startswith(code) for t in tokens(hsn))

    def history_of(code):
        out = []
        for k, vs in H.rows.items():
            if any(covers(v["hsn"], code) for v in vs):
                out.append({"key": "|".join(k), "versions": [{x: v.get(x) for x in ("from", "to", "cgst_rate", "hsn", "by")}
                                                            | {"description": v["description"][:200]} for v in vs]})
        return sorted(out, key=lambda x: sort_key(tuple(x["key"].split("|"))))

    spot = {h: history_of(h) for h in ("8471", "6109", "2106", "8703", "3004", "9619")}

    rows_out = []
    for k in sorted(H.rows, key=sort_key):
        rows_out.append({"base": k[0], "schedule": k[1], "sno": k[2], "versions": H.rows[k]})
    out = {
        "about": "CGST rate Schedules as they stood on any date: 1/2017-Central Tax (Rate) from 1 July 2017 with its "
                 "amendments applied in order of issue, then 9/2025-Central Tax (Rate) (which superseded it) from its "
                 "commencement with its own amendments. Versions are inclusive date ranges; to=null means in force. "
                 "Only mechanically applicable instructions are applied; the rest are listed in 'unapplied'.",
        "bases": {BASE1: {"date": b1["date"], "in_force_from": "2017-07-01", "rates": RATES[BASE1],
                          "read_check": base1_check},
                  BASE2: {"date": b2["date"] if b2 else None, "in_force_from": iso(supersede[0]) if supersede else None,
                          "rates": RATES[BASE2], "numbering_check": base2_check if b2 else None}},
        "amended_by_check": completeness,
        "counts": {"rows": len(rows_out), "versions": sum(len(r["versions"]) for r in rows_out),
                   "amendments_applied": len(applied), "unapplied": len(unapplied),
                   "notifications_read": len(log)},
        "check_1_july_2017_equals_original": july,
        "notifications": log,
        "never_in_force": skipped,
        "effective_out_of_issue_order": [x["id"] for i, x in enumerate(log) if any(
            y["effective"] > x["effective"] for y in log[:i] if y.get("effective") and x.get("effective"))],
        "unapplied": unapplied,
        "spot_checks": spot,
        "rows": rows_out,
    }
    OUT.write_text(json.dumps(out, ensure_ascii=False, indent=1))
    print(json.dumps({"counts": out["counts"], "july_ok": july["ok"], "completeness": completeness,
                      "base1": base1_check, "base2": base2_check if b2 else None}, indent=1))


if __name__ == "__main__":
    sys.exit(main())
