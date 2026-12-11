#!/usr/bin/env python3
"""The compensation cess rate Schedule of 1/2017-Compensation Cess (Rate) as it stood on any date, built by applying
the amending notifications to the original, until the cess ended.

    python3 tools/gst_cess_history.py

Inputs:
  build/gst-notifications.json  every GST notification: date, amended_by, text
  sources/gst/notifications/    the PDFs, read again with pdftotext -layout
Output:
  build/gst-cess-history.json   for every row (S. No.) a list of versions
                                {from, to, hsn, description, rate, rate_parsed, by, clause, date_basis}

Rules (as in tools/gst_rate_history.py, whose helpers are used):
  * An amendment takes effect on its stated "shall come into force" date; failing that, on its date of issue. A
    corrigendum takes effect on its date of issue, but not before the notification it corrects came into force.
  * Only mechanically applicable instructions are applied: insertion, omission and substitution of serial numbers;
    substitution of the entry in column (2), (3) or (4); "after the words X the words Y shall be inserted" and the
    other word operations of the rate history (the words X must occur exactly once). Anything else goes to
    "unapplied" with the instruction and the reason. Nothing is guessed.
  * A corrigendum that points at a Gazette page and line is applied only when its words occur exactly once in the
    notification as issued and once in the rows in force (tools/gst_exemption_history.page_line_by_words).
  * The Schedule has four columns: (1) S. No., (2) Chapter/Heading, (3) Description of Goods, (4) Rate of cess.
    "rate" keeps the exact words of column (4); "rate_parsed" is its parsed form where it parses (ad valorem,
    specific per tonne / per thousand, both, the higher of the two, a multiple of retail sale price, nil), else null.
  * The end of the cess is read from the history itself: the first day on which every row in force is nil, and the
    notification that made the last rows nil. The levy period fixed by the GST (Period of Levy and Collection of
    Cess) Rules, 2022 is recorded beside it, from its own text.
"""
import json
import re
import sys
from datetime import date, timedelta
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gst_rate_history as G  # noqa: E402
import gst_exemption_history as E  # noqa: E402

BUILD = G.BUILD
OUT = BUILD / "gst-cess-history.json"
BASE = "1/2017-Compensation Cess (Rate)"
D0 = date(2017, 7, 1)
COLS = {"2": "hsn", "3": "description", "4": "rate"}
SN, SNO, LIST = G.SN, G.SNO, G.LIST


def iso(d):
    return d.isoformat() if d else None


# ------------------------------------------------------------------ the rate column

ATOM = r"(?:\d+(?:\.\d+)?\s*%|\d*\.?\d+\s*R\b|Rs\.?\s*[\d,]+|Rs\.?|NIL|Nil|nil)"
TAILW = r"(?:per|thousand,?|tonne|unit|whichever|is|higher,?|or|\+|[\d,]+)"
RATE_FULL = re.compile(rf"^{ATOM}(?:\s*(?:\+|or)?\s*(?:{ATOM}|{TAILW}))*\s*$")
RATE_CONT = re.compile(rf"^(?:[\d,]+\s+)?(?:per|thousand,?|tonne|unit|whichever|is|higher,?|or)(?:\s+{TAILW})*\s*$")


def split_rate(line, threshold, cont_threshold, has_rate):
    """(line without the rate, rate words or None). The rate is the longest tail of the line, starting at a word
    boundary at or right of the threshold, that reads as a rate (or, on a row that already has one, as its
    continuation: 'per thousand,', 'whichever is', 'higher')."""
    s = line.rstrip()
    starts = [m.start() for m in re.finditer(r"(?:(?<=\s)|^)\S", s)]
    for p in starts:
        seg = s[p:]
        seg_c = re.sub(r"[”\"]?\s*[;]?\s*$", "", seg).strip()
        if not seg_c:
            continue
        if p >= threshold and RATE_FULL.match(seg_c) and re.match(rf"{ATOM}", seg_c):
            if re.match(r"Rs\.?$", seg_c) and p < cont_threshold:
                continue
            return s[:p], seg_c
        if has_rate and p >= cont_threshold and RATE_CONT.match(seg_c):
            return s[:p], seg_c
    return s, None


WJ = "\u2060"


def protect(lines):
    """The row reader drops any line starting 'S. No.' as a repeated table heading; a description line in the
    description column ('S. No. 30 above') is kept by joining its words with an invisible character."""
    return [re.sub(r"^(\s{15,})S\.\s*No", lambda m: m.group(1) + "S." + WJ + "No", l) for l in lines]


def mark_rates(lines, threshold, cont_threshold):
    """Replace the rate words of each line by a marker the row reader carries into the description."""
    out, has = [], False
    for l in protect(lines):
        if G.ROW_RE.match(l.replace("\f", "")):
            has = False
        left, rate = split_rate(l, threshold, cont_threshold, has)
        if rate:
            has = True
            out.append(left + "  ⟦" + rate.replace(" ", "_") + "⟧")
        else:
            out.append(l)
    return out


def unmark(rows):
    for r in rows:
        parts = re.findall(r"⟦([^⟧]*)⟧", r["description"])
        r["description"] = G.norm_space(re.sub(r"\s*⟦[^⟧]*⟧\s*", " ", r["description"])).replace("S." + WJ + "No", "S. No")
        r["description"] = re.sub(r"\s+([,;.])", r"\1", r["description"])
        r["rate"] = G.norm_space(" ".join(p.replace("_", " ") for p in parts)) or None
        r["rate_lines"] = [p.replace("_", " ") for p in parts]
    return rows


def parse_rate(s):
    if not s:
        return None
    t = G.norm_space(s).replace("Rs .", "Rs.").rstrip(" .;")
    num = r"(\d+(?:\.\d+)?)"
    amt = r"Rs\.?\s*([\d,]+)"
    if re.fullmatch(r"(?i)nil", t):
        return {"kind": "nil"}
    m = re.fullmatch(num + r"\s*%", t)
    if m:
        return {"kind": "ad_valorem", "percent": float(m.group(1))}
    m = re.fullmatch(amt + r"\s+per\s+(tonne|thousand)", t)
    if m:
        return {"kind": "specific", "rupees": int(m.group(1).replace(",", "")), "per": m.group(2)}
    m = re.fullmatch(num + r"\s*%\s*\+\s*" + amt + r"\s+per\s+(thousand|tonne)", t)
    if m:
        return {"kind": "ad_valorem_plus_specific", "percent": float(m.group(1)),
                "rupees": int(m.group(2).replace(",", "")), "per": m.group(3)}
    m = re.fullmatch(num + r"\s*%\s+or\s+" + amt + r"\s+per\s+(thousand|tonne),?\s+whichever\s+is\s+higher", t)
    if m:
        return {"kind": "higher_of_ad_valorem_and_specific", "percent": float(m.group(1)),
                "rupees": int(m.group(2).replace(",", "")), "per": m.group(3)}
    m = re.fullmatch(r"(\d*\.?\d+)\s*R\s+per\s+unit", t)
    if m:
        return {"kind": "retail_sale_price_multiple", "factor": float(m.group(1)), "per": "unit",
                "note": "R = retail sale price (Explanation (4), inserted by 2/2023-Compensation Cess (Rate))"}
    items = re.findall(r"(?i)\d+(?:\.\d+)?\s*%|nil", t)
    if len(items) > 1 and re.fullmatch(r"(?i)(?:\s*(?:\d+(?:\.\d+)?\s*%|nil)\s*)+", t):
        return {"kind": "per_item", "items": [parse_rate(x) for x in items],
                "note": "one rate for each lettered item of the description, in order"}
    return None


def is_nil(p):
    return bool(p) and (p["kind"] == "nil" or p["kind"] == "per_item" and all(is_nil(x) for x in p["items"]))


# ------------------------------------------------------------------ reading tables

HEADER = re.compile(r"^\s*(?:S\.|No\.)?\s*(?:Chapter\s*/|Heading\s*/|Sub-heading|/\s*Tariff\s*item)|^\s*S\.\s+Chapter")
COLHEAD = re.compile(r"^\s*\(1\)\s+\(2\)\s+\(3\)\s+\(4\)")


def original_rows(text):
    lines, on, th = [], False, None
    for line in text.splitlines():
        if not on and re.match(r"^\s*S(?:CHEDULE|chedule)\s*$", line):
            on = True
            continue
        if on and re.match(r"^\s{0,3}Explanation", line):
            break
        if not on:
            continue
        if COLHEAD.match(line):
            th = line.index("(4)") - 16
            continue
        if HEADER.match(line):
            continue
        lines.append(line)
    rows = unmark(G.rows_from_lines(mark_rates(lines, th or 60, th or 60), require_dot=True))
    return rows, th


CLAUSE_LINE = re.compile(r"^\s{0,12}(?:\((?:[ivxlc]+|[a-z]{1,2})\)\s*\S|(?:[IVX]+|[ivxl]+)\.\s+\S|\d\.\s+\S|\[\s*F|Note\b)")


def table_lines(text, a):
    """Layout lines of a table starting at layout offset a, up to the next clause."""
    ls = text.rfind("\n", 0, a) + 1
    lines = text[ls:].split("\n")
    pre = a - ls
    lines[0] = " " * pre + lines[0][pre:]
    out = [lines[0]]
    for l in lines[1:]:
        if CLAUSE_LINE.match(l) or re.match(r"^\s*(?:\[\s*F\s*\.?\s*No|Note\s*:|Under\s+Secretary|\(\s*[A-Z][A-Za-z.]*"
                                             r"(?:\s+[A-Z][A-Za-z.]*)*\s*\)\s*$)", l):
            break
        out.append(l)
    return out, pre


def rows_from_table(lines, pre):
    th, body = None, []
    for l in lines:
        if COLHEAD.match(l):
            th = l.index("(4)") - 16
            continue
        body.append(re.sub(r"[“”\"]\s*[;.]?\s*$|^(\s*)[“\"]", lambda m: (m.group(1) or "") + " ", l))
    while body and not body[-1].strip():
        body.pop()
    rows = G.rows_from_lines(mark_rates(body, th if th is not None else 0, th if th is not None else 55),
                             max_indent=max(12, pre + 8))
    rows = unmark(rows)
    for r in rows:
        r["description"] = re.sub(r"[”\"]\s*;?\s*$", "", r["description"]).strip(" ;")
    return rows


def quote_table(text, qspan):
    lines, pre = table_lines(text, qspan[0] - 1)
    return rows_from_table(lines, pre)


def unquoted_table(text, anchor):
    """A table printed without quotation marks after its instruction ('the following ... inserted (1) (2) (3) (4)
    42A. ...'): from the column heading that follows the instruction to the next clause."""
    c, idx = G.collapse(text)
    m = re.search(anchor, c)
    if not m:
        return []
    a = idx[m.end()]
    h = re.compile(r"^\s*\(1\)\s+\(2\)\s+\(3\)\s+\(4\)", re.M).search(text, a)
    if not h:
        return []
    lines, pre = table_lines(text, h.start())
    return rows_from_table(lines, 0)


# ------------------------------------------------------------------ history

class History:
    def __init__(self):
        self.rows, self.current = {}, {}

    def start(self, key, vals, d, by, clause, basis):
        self._close(key, d)
        v = {"from": iso(d), "to": None, "hsn": vals["hsn"], "description": vals["description"], "rate": vals["rate"],
             "rate_parsed": parse_rate(vals["rate"]), "by": by, "clause": clause, "date_basis": basis}
        vs = self.rows.setdefault(key, [])
        if vs and vs[-1]["from"] == v["from"] and vs[-1]["to"] == iso(d - timedelta(days=1)):
            old = vs.pop()
            v["also_by"] = old.get("also_by", []) + ([old["by"]] if old["by"] != by else [])
        vs.append(v)
        self.current[key] = v

    def _close(self, key, d):
        v = self.current.pop(key, None)
        if v:
            v["to"] = iso(d - timedelta(days=1))

    def end(self, key, d):
        self._close(key, d)


def fix_clauses(clauses):
    """The exemption-history repairs, and: a part numbered 'II.' / 'III.' ('II. In the Explanation') is its own
    clause."""
    out = []
    for c in E.fix_clauses(clauses):
        out += [x for x in re.split(r"\s(?=(?:II|III|IV|V|VI)\.\s+(?:In|in|After|after)\s)|\s(?=[ivxlc]{1,7}\.\s+"
                                    r"(?:against|after|for|in)\s)", c) if x.strip()]
    return out


VERB = r"shall\s+be\s+(?:substituted|inserted|omitted|added|re-?numbered)|\bread\b|\bomit\b|\binsert\b"
REL = r"(?:the\s+)?(?:corresponding\s+)?entr(?:y|ies)\s+(?:relat(?:ing|ed)\s+(?:thereto|the)|thereof)"


def apply_notification(H, nid, notif, unapplied, applied, log, d, basis, corrigendum=False):
    am = G.read_amendment(nid, notif, BASE)
    clauses = fix_clauses(am["clauses"])
    Q, QL, text = am["quotes"], am["qlayout"], am["text"]
    ctx = {"snos": None, "col": None}
    n0 = len(applied)

    def un(cl, why):
        unapplied.append({"by": nid, "effective": iso(d), "instruction": G.restore(cl, Q), "reason": why})

    def put(k, vals, cl, op):
        H.start(k, vals, d, nid, G.restore(cl, Q)[:400], basis)
        applied.append({"by": nid, "op": op, "key": k})

    def rows_after(head, start, cl):
        rows = []
        for qi in [int(x) for x in re.findall(r"Q(\d+)", head[start:])]:
            rows += quote_table(text, QL[qi])
        if not rows and not re.search(r"Q\d+", head[start:]):
            msn = re.search(rf"(after|for)\s+{SN}\s*({SNO})", head[start:], re.I)
            if msn:
                anchor = rf"{msn.group(1)}\s+{SN}\s*{re.escape(msn.group(2))}\b.{{0,200}}?(?:inserted|substituted)"
                rows = unquoted_table(text, anchor)
                for r in rows:
                    r["read_without_quotation_marks"] = True
        return rows

    def do(cl):
        head = cl
        if re.search(r"\b(?:in|to|after|before)\s+(?:the\s+)?(?:Explanation|[Pp]aragraph\s+\d+|Illustration|opening\s+"
                     r"paragraph)\b", head, re.I) and not re.search(rf"(?:against|in|for|after)\s+{SN}\s*{SNO}", head):
            if re.search(VERB, head):
                un(cl, "amends the Explanation or a paragraph, not a row of the Schedule")
            return
        mcol = re.search(r"[Cc]olumns?\s*\(\s*(\d)\s*\)", head)
        if not re.search(VERB, head):
            msn = re.search(rf"(?:against|in|for)\s+(?:the\s+)?{SN}\s*({LIST})", head, re.I)
            if msn:
                ctx["snos"], ctx["col"] = G.sno_list(msn.group(1)), None
            if mcol:
                ctx["col"] = mcol.group(1)
            return

        # insertion of serial numbers
        mi = re.search(rf"(after|before)\s+{SN}\s*({SNO})\.?\s*,?\s*(?:and\s+{REL})?\s*,?\s*(?:the\s+)?following.*?"
                       rf"(inserted|substituted)", head, re.I | re.S)
        mi_for = re.search(rf"for\s+{SN}\s*({LIST})\s*,?\s*and\s+{REL}\s*,?\s*(?:the\s+)?following.*?inserted", head,
                           re.I | re.S)
        if mi and mi.group(3) == "substituted" or mi_for:
            un(cl, "the instruction mixes 'after/for S. No.' with 'inserted/substituted'; not applied")
            return
        if mi:
            rows = rows_after(head, mi.start(), cl)
            if not rows:
                un(cl, "could not read the inserted rows")
                return
            for r in rows:
                k = r["sno"]
                if k in H.current:
                    un(cl, f"S. No. {k} to be inserted is already in force")
                    continue
                put(k, r, cl, "insert")
                if r.get("read_without_quotation_marks"):
                    H.rows[k][-1]["read_without_quotation_marks"] = True
            return

        # substitution of serial numbers and entries
        ms = re.search(rf"for\s+{SN}\s*({LIST})\s*,?\s*and\s+{REL}\s*,?\s*(?:the\s+)?following.*?substituted", head,
                       re.I | re.S)
        if ms:
            olds = G.sno_list(ms.group(1))
            rows = rows_after(head, ms.start(), cl)
            if not rows:
                un(cl, "could not read the substituted rows")
                return
            missing = [x for x in olds if x not in H.current]
            if missing:
                un(cl, f"S. No. {', '.join(missing)} not in force")
                return
            new = {r["sno"] for r in rows}
            clash = [r["sno"] for r in rows if r["sno"] not in olds and r["sno"] in H.current]
            if clash:
                un(cl, f"substituted S. No. {', '.join(clash)} already in force")
                return
            for x in olds:
                if x not in new:
                    H.end(x, d)
                    applied.append({"by": nid, "op": "omit_by_substitution", "key": x})
            for r in rows:
                put(r["sno"], r, cl, "substitute_row")
            return

        # omission
        mo = re.search(rf"{SN}\s*({LIST})\s*,?\s*and\s+{REL}\s*,?\s*shall\s+be\s+omitted", head, re.I)
        if mo:
            for x in G.sno_list(mo.group(1)):
                if x in H.current:
                    H.end(x, d)
                    applied.append({"by": nid, "op": "omit", "key": x})
                else:
                    un(cl, f"S. No. {x} to be omitted not in force")
            return

        # operations inside an entry
        msn = re.search(rf"(?:against|in|for)\s+(?:the\s+)?{SN}\s*({LIST})", head, re.I)
        if msn:
            ctx["snos"], ctx["col"] = G.sno_list(msn.group(1)), None
        if mcol:
            ctx["col"] = mcol.group(1)
        if not ctx["snos"]:
            un(cl, "no serial number in context")
            return
        targets = []
        for x in ctx["snos"]:
            if x in H.current:
                targets.append(x)
            else:
                un(cl, f"S. No. {x} not in force")
        if not targets:
            return
        qs = [int(x) for x in re.findall(r"Q(\d+)", head)]

        # the whole entry in a column
        if re.search(r"for\s+the\s+entr(?:y|ies)\b", head, re.I) and re.search(r"shall\s+be\s+substituted", head) \
                and not re.search(r"\b(?:words?|figures?|letters?|brackets?|expression|portion)\b", head) and len(qs) == 1:
            col = ctx["col"]
            if col not in COLS:
                un(cl, "column to substitute not stated")
                return
            val = re.sub(r"[”\"]$", "", G.clean_q(Q[qs[0]]).rstrip(";").strip()).strip()
            for k in targets:
                vals = dict(H.current[k])
                vals[COLS[col]] = val
                put(k, vals, cl, f"substitute_column_{col}")
            return

        if re.search(r"\bExplanation\b|\bproviso\b|\bitem\b", head):
            un(cl, "changes an Explanation, item or proviso inside an entry")
            return

        done = False
        for rx, kind in G.TEXT_OPS:
            for m in rx.finditer(head):
                done = True
                g = [int(x) if x and x.isdigit() else x for x in m.groups()]
                if ctx["col"] not in COLS:
                    un(cl, "column not stated for a change of words")
                    continue
                field = COLS[ctx["col"]]
                for k in targets:
                    v = H.current[k]
                    cur = G.nq(v[field] or "")
                    if kind == "append":
                        y = G.nq(Q[g[0] if g[0] is not None else g[1]])
                        sa = sb = len(cur)
                    elif kind == "portion":
                        x1, x2, y = G.nq(Q[g[0]]), G.nq(Q[g[1]]), G.nq(Q[g[2]])
                        s1, _ = G.find_once(cur, x1)
                        s2, _ = G.find_once(cur, x2)
                        if not (len(s1) == 1 and len(s2) == 1 and s1[0][0] <= s2[0][0]):
                            un(cl, f"words “{x1}” … “{x2}” not found once in column ({ctx['col']}) of S. No. {k}")
                            continue
                        sa, sb = s1[0][0], s2[0][1]
                    else:
                        if kind == "replace":
                            x, y = G.nq(Q[g[0]]), G.nq(Q[g[1]])
                        elif kind == "insert":
                            x, y = G.nq(Q[g[1]]), G.nq(Q[g[2]])
                        else:
                            x, y = G.nq(Q[g[0]]), ""
                        sp, how = G.find_once(cur, x)
                        if len(sp) != 1:
                            un(cl, f"words “{x}” not found once in column ({ctx['col']}) of S. No. {k} as it stood"
                                   f" (found {len(sp)} times)")
                            continue
                        sa, sb = sp[0]
                    if kind in ("portion", "replace", "omit"):
                        new = cur[:sa] + y + cur[sb:]
                    elif kind == "insert":
                        sep = "" if y[:1] in ",;.)" else " "
                        new = cur[:sb] + sep + y + cur[sb:] if g[0].lower() == "after" else cur[:sa] + y + " " + cur[sa:]
                    else:
                        sep = "" if y[:1] in ",;.)" else " "
                        new = cur + sep + y
                    vals = dict(v)
                    vals[field] = G.norm_space(re.sub(r"\s+([,;.\]])", r"\1", new))
                    put(k, vals, cl, f"words_{kind}_column_{ctx['col']}")
            if done:
                break
        if not done:
            un(cl, "instruction not in a form applied mechanically")

    for cl in clauses:
        na, nu = len(applied), len(unapplied)
        do(cl)
        if len(applied) == na and len(unapplied) == nu and re.search(VERB, cl):
            un(cl, "instruction had no effect (not recognised)")
    log.append({"id": nid, "date": notif["date"], "effective": iso(d), "date_basis": basis,
                "applied": len(applied) - n0, "clauses": len(clauses), "corrigendum": corrigendum})


# ------------------------------------------------------------------ main

def on(H, day):
    out = {}
    for k, vs in H.rows.items():
        for v in vs:
            if v["from"] <= day and (v["to"] is None or v["to"] >= day):
                out[k] = v
    return out


def sno_key(s):
    m = re.match(r"(\d+)\s*(.*)", s)
    return (int(m.group(1)), m.group(2)) if m else (0, s)


def main():
    notifs = {n["id"]: n for n in json.load(open(BUILD / "gst-notifications.json"))}
    base = notifs[BASE]
    btext = G.pdf_text(base["file"])
    rows, th = original_rows(btext)
    nums = [sno_key(r["sno"])[0] for r in rows]
    numbering = {"rows": len(rows), "last": max(nums), "missing": sorted(set(range(1, max(nums) + 1)) - set(nums)),
                 "repeated": sorted({n for n in nums if nums.count(n) > 1}),
                 "rate_column_from": f"column {th + 16} of the layout text (heading '(4)'), rate words read right "
                                     "of column " + str(th),
                 "rows_without_rate": [r["sno"] for r in rows if not r["rate"]],
                 "rates_not_parsed": [{"sno": r["sno"], "rate": r["rate"]} for r in rows if not parse_rate(r["rate"])]}

    H = History()
    for r in rows:
        H.start(r["sno"], r, D0, BASE, "original Schedule",
                "date of commencement stated in the notification (1 July 2017); issued 28 June 2017")
    original = {k: dict(v) for k, v in H.current.items()}

    texts = {}
    ids, completeness = E.amendment_chain(notifs, BASE, texts)
    unapplied, applied, log = [], [], []
    for nid in ids:
        n = notifs[nid]
        if nid.startswith("Corrigendum"):
            d, basis = G.corrigendum_effective(n)
            if d < D0:
                d, basis = D0, (f"date of issue ({n['date']}, corrigendum) is before {BASE} came into force; "
                                "applied from its commencement, 1 July 2017")
            if not n.get("file"):
                unapplied.append({"by": nid, "effective": iso(d), "instruction": "(whole corrigendum)",
                                  "reason": "no PDF of this corrigendum in sources/gst/notifications"})
                continue
            E.page_line_corrigendum(nid, n, BASE, unapplied)

            def put(k, field, new, ins, d=d, basis=basis, nid=nid):
                vals = dict(H.current[k])
                vals[field] = new
                H.start(k, vals, d, nid, ins[:400], basis)
            # the exemption helper addresses rows as (base, ...) keys; here a key is the S. No. itself
            shim = _KeyShim(H)
            E.page_line_by_words(shim, nid, BASE, btext, d, basis, unapplied, applied, COLS,
                                 lambda k, f, new, ins: put(k[2], f, new, ins))
            log.append({"id": nid, "date": n["date"], "effective": iso(d), "date_basis": basis,
                        "applied": sum(1 for a in applied if a["by"] == nid), "corrigendum": True})
            continue
        d, basis = G.effective(n, texts.get(nid) or G.norm_space(G.pdf_text(n["file"])))
        apply_notification(H, nid, n, unapplied, applied, log, d, basis)

    # checks: on 1 July 2017 every row equals the original, except rows changed by something in force that day
    day1 = on(H, D0.isoformat())
    same, differ = 0, []
    for k in set(original) | set(day1):
        o, v = original.get(k), day1.get(k)
        if o and v and all(o[f] == v[f] for f in COLS.values()):
            same += 1
        else:
            differ.append({"sno": k, "by": v["by"] if v else None})
    same_day = {x["id"] for x in log if x.get("effective") == D0.isoformat()}
    leaks = [x for x in differ if x["by"] not in same_day]
    first = {"original_rows": len(original), "equal_on_2017-07-01": same, "differ": differ,
             "differences_not_explained_by_an_instrument_in_force_that_day": leaks, "ok": not leaks}

    # the end of the cess: the first day from which every row in force is nil
    days = sorted({v["from"] for vs in H.rows.values() for v in vs})
    end = None
    for dd in days:
        cur = on(H, dd)
        if cur and all(is_nil(v["rate_parsed"]) for v in cur.values()):
            end = dd
            break
    by_end = sorted({v["by"] for v in on(H, end).values() if v["from"] == end}) if end else []
    last_nonnil = {}
    if end:
        prev = on(H, iso(date.fromisoformat(end) - timedelta(days=1)))
        last_nonnil = {k: v["rate"] for k, v in prev.items() if not is_nil(v["rate_parsed"])}
    levy = None
    for nid, n in notifs.items():
        t = G.norm_space(n.get("text") or "")
        m = re.search(r"period for levy and collection of cess.{0,200}?shall be\s+upto\s+the\s+(?:\S+\s+){0,2}?"
                      r"(\d{1,2}\w*\s+\w+,?\s*\d{4})", t, re.I)
        if m and n.get("type") == "Compensation Cess":
            levy = {"id": nid, "date": n["date"], "levy_and_collection_up_to": iso(G.parse_day(m.group(1))),
                    "words": m.group(0)}
    end_info = {"all_rows_nil_from": end, "made_nil_by": by_end,
                "rows_still_levied_the_day_before": last_nonnil,
                "how_found": "first day on which every row in force has a nil rate, from the versions above",
                "period_of_levy_rules": levy,
                "note": "From that day 1/2017-Compensation Cess (Rate) stands with every rate Nil; it was not "
                        "rescinded by any notification in build/gst-notifications.json."}
    for k, vs in H.rows.items():
        for v in vs:
            v.pop("rate_lines", None)
    rows_out = [{"sno": k, "versions": H.rows[k]} for k in sorted(H.rows, key=sno_key)]

    def history_of(pred):
        return [{"sno": r["sno"], "versions": [{x: v[x] for x in ("from", "to", "hsn", "rate", "rate_parsed", "by",
                                                                  "date_basis")} | {"description": v["description"][:160]}
                                               for v in r["versions"]]}
                for r in rows_out if any(pred(v) for v in r["versions"])]

    spot = {"cigarettes 2402 20": history_of(lambda v: "2402 20" in v["hsn"]),
            "motor cars 8703": history_of(lambda v: "8703" in v["hsn"]),
            "coal 2701": history_of(lambda v: "2701" in v["hsn"] or re.match(r"27\b", v["hsn"] or "")),
            "aerated waters 2202": history_of(lambda v: v["hsn"].replace(" ", "").startswith("2202"))}
    out = {
        "about": f"Compensation cess rates on goods: {BASE} from 1 July 2017 with its amendments applied in order of "
                 "issue, until every rate was Nil. Versions are inclusive date ranges; to=null means in force. 'rate' "
                 "is the exact words of column (4); 'rate_parsed' its parsed form, null where it does not parse. Only "
                 "mechanically applicable instructions are applied; the rest are listed in 'unapplied'.",
        "base": {"id": BASE, "date": base["date"], "in_force_from": D0.isoformat(), "numbering_check": numbering},
        "amended_by_check": completeness,
        "end_of_cess": end_info,
        "counts": {"rows": len(rows_out), "versions": sum(len(r["versions"]) for r in rows_out),
                   "amendments_applied": len(applied), "unapplied": len(unapplied), "notifications_read": len(log),
                   "rates_parsed": sum(1 for r in rows_out for v in r["versions"] if v["rate_parsed"]),
                   "rates_not_parsed": sum(1 for r in rows_out for v in r["versions"] if not v["rate_parsed"])},
        "check_1_july_2017_equals_original": first,
        "notifications": log,
        "unapplied": unapplied,
        "spot_checks": spot,
        "rows": rows_out,
    }
    OUT.write_text(json.dumps(out, ensure_ascii=False, indent=1))
    print(json.dumps({"counts": out["counts"], "first_day_ok": first["ok"], "numbering": numbering,
                      "completeness": completeness, "end": end_info}, indent=1, ensure_ascii=False))


class _KeyShim:
    """Present the cess History (keyed by S. No.) to E.page_line_by_words, which expects (base, schedule, S. No.)."""

    def __init__(self, H):
        self.H = H

    @property
    def current(self):
        return {(BASE, "I", k): v for k, v in self.H.current.items()}

    @property
    def rows(self):
        return {(BASE, "I", k): v for k, v in self.H.rows.items()}


if __name__ == "__main__":
    sys.exit(main())
