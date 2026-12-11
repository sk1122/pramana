#!/usr/bin/env python3
"""The CGST goods exemption Schedule as it stood on any date, built by applying the amending notifications to the
original.

    python3 tools/gst_exemption_history.py

Inputs:
  build/gst-notifications.json  every GST notification: date, amended_by, rescinded_by, supersedes
  sources/gst/notifications/    the PDFs, read again with pdftotext -layout
Output:
  build/gst-exemption-history.json   for every row (base notification, S. No.) a list of versions
                                     {from, to, hsn, description, condition, by, clause, date_basis}

The engine is the one in tools/gst_rate_history.py (same rules, same instruction forms, same "unapplied" list):
  * An amendment takes effect on its stated "shall come into force" date; failing that, on its date of issue.
  * Amendments are applied in order of issue; only mechanically applicable instructions are applied.
  * 2/2017-Central Tax (Rate) has one Schedule with three columns (S. No., Chapter/Heading, Description of Goods)
    and no Schedule number; the engine addresses it as Schedule "I".
  * Neither 2/2017 nor its successor has a condition column. "condition" is the description's own words from
    "subject to" to the end of the entry, where the entry has them; otherwise null. The description is kept whole.
  * The successor that superseded 2/2017 is found in build/gst-notifications.json (its "supersedes" field and its
    text "in supersession of ... 2/2017-Central Tax (Rate)"); from its commencement rows come from it.
"""
import json
import re
import sys
from datetime import date
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gst_rate_history as G  # noqa: E402

ROOT = G.ROOT
BUILD = G.BUILD
OUT = BUILD / "gst-exemption-history.json"
BASE1 = "2/2017-Central Tax (Rate)"
SCHED = "I"
D0 = date(2017, 7, 1)


def base_rx(nid):
    m = re.match(r"(\d+)/(\d{4})-(.*)$", nid)
    num, yr, typ = m.groups()
    typ = r"\s*".join(re.escape(w) for w in typ.replace("(", " ( ").replace(")", " ) ").split())
    return re.compile(rf"(?<!\d)0?{num}\s*/\s*{yr}\s*[-–]\s*{typ}")


def find_successor(notifs, base):
    """The notification that superseded base: listed in 'supersedes', confirmed by its text."""
    rx = base_rx(base)
    out = []
    for nid, n in notifs.items():
        if not n.get("file"):
            continue
        listed = base in (n.get("supersedes") or [])
        t = G.norm_space(n.get("text") or "")
        said = re.search(r"in\s+supersession\s+of\s+the\s+notification.{0,200}?" + rx.pattern, t)
        if listed or said:
            out.append({"id": nid, "date": n["date"], "listed_in_supersedes": listed, "text_says_supersession": bool(said)})
    return out


def amendment_chain(notifs, base, texts):
    """amended_by, checked against a scan of every text of the same type that says it amends base."""
    rx = base_rx(base)
    typ = notifs[base]["type"]
    found, corr, mention = set(), [], []
    for nid, n in notifs.items():
        if n.get("type") != typ and not nid.startswith("Corrigendum") or nid == base:
            continue
        if nid.startswith("Corrigendum"):
            if rx.search(n.get("subject") or ""):
                corr.append(nid)
            continue
        if not n.get("file"):
            continue
        t = texts.setdefault(nid, G.norm_space(G.pdf_text(n["file"])))
        if not rx.search(t):
            continue
        if re.search(r"(?:amendments?|amend)\s+(?:further\s+to\s+amend\s+)?in\s+the\s+notification.{0,250}?" + rx.pattern, t):
            found.add(nid)
        else:
            mention.append(nid)
    listed = set(notifs[base].get("amended_by", []))
    check = {"amended_by_listed": len(listed), "amending_found_by_text_scan": len(found),
             "listed_not_found": sorted(listed - found), "found_not_listed": sorted(found - listed),
             "corrigenda": sorted(corr), "mention_only": sorted(mention)}
    ids = sorted(listed | found | set(corr),
                 key=lambda i: (notifs[i]["date"], int(notifs[i]["number"]) if (notifs[i].get("number") or "").isdigit() else 0))
    return ids, check


def schedule_lines(text):
    """Lines of the single Schedule: from the 'Schedule' heading to the Explanation."""
    out, on = [], False
    for line in text.splitlines():
        if not on and re.match(r"^\s*S(?:CHEDULE|chedule)\s*$", line):
            on = True
            continue
        if on and re.match(r"^\s{0,3}Explanation", line):
            break
        if on:
            out.append(line)
    return out


def load_base(notifs, nid):
    text = G.pdf_text(notifs[nid]["file"])
    lines = schedule_lines(text)
    rows = G.rows_from_lines(lines, require_dot=True)
    # a line holding only a short number at the left (the end of an HSN code: "9619 00 10 or 9619 00" / "20") is
    # dropped by the reader as a page number; page numbers stand in the middle of the page
    by_sno = {r["sno"]: r for r in rows}
    last = None
    for l in lines:
        m = G.ROW_RE.match(l.replace("\f", ""))
        if m and m.group(2).replace(" ", "") in by_sno and len(m.group(1)) < 12:
            last = m.group(2).replace(" ", "")
            continue
        mn = re.fullmatch(r"(\s*)(\d{1,3})\s*", l.replace("\f", ""))
        if mn and len(mn.group(1)) < 20 and last:
            by_sno[last]["hsn"] = G.norm_space(by_sno[last]["hsn"] + " " + mn.group(2))
            by_sno[last]["hsn_continuation_line"] = True
    for r in rows:
        # 'Chapter/Heading' printed with commas and no spaces ("9608,9609") is not seen as HSN by the reader
        m = re.match(r"((?:\d{2,8}\s?,\s?)+\d{2,8})\s+(\S.*)$", r["description"])
        if not r["hsn"] and m:
            r["hsn"], r["description"], r["hsn_split_from_description"] = m.group(1), m.group(2), True
    nums = [int(re.match(r"\d+", r["sno"]).group()) for r in rows]
    last = max(nums) if nums else 0
    check = {"rows": len(rows), "last": last, "missing": sorted(set(range(1, last + 1)) - set(nums)),
             "repeated": sorted({n for n in nums if nums.count(n) > 1}),
             "rows_without_hsn": [r["sno"] for r in rows if not r["hsn"]]}
    return rows, check


def condition_of(desc):
    m = re.search(r"\bsubject\s+to\b.*$", desc or "", re.I | re.S)
    return m.group(0).strip() if m else None


def single_schedule(clause):
    """'in the Schedule' (no number) -> 'in the Schedule I', so the rate-history engine finds its context."""
    return re.sub(r"\b(in|after|In|After)\s+(?:the\s+)?(?:Schedule|SCHEDULE)\b(?!\s*[-–—]?\s*[IVX]+\b)",
                  lambda m: f"{m.group(1)} the Schedule {SCHED}", clause)


_orig_read = G.read_amendment


def fix_clauses(clauses):
    """Two repairs to the clause split, both mechanical: a corrigendum's first clause starts at its own 'In the
    Schedule' (not at the letterhead); and a numbered part '(2) in the Explanation' after a clause is its own clause."""
    out = []
    for c in clauses:
        m = re.search(r"\bIn\s+the\s+Schedule\b", c)
        if m and m.start() > 0 and re.search(r"GOVERNMENT\s+OF\s+INDIA", c[:m.start()]):
            c = c[m.start():]
        out += [x for x in re.split(r"(?<=[;.])\s*(?=\(\d\)\s+(?:in|after)\s+the\s+(?:Explanation|Schedule|ANNEXURE))", c)
                if x.strip()]
    return [single_schedule(c) for c in out]


_orig_quote_rows = G.quote_rows


def _quote_rows(text, span, collapsed_q, no_sno=False):
    """The rate-history reader stops at a run-on HSN line that has no digit ("or" above "9619 00 20"); go on while
    every token of the line is an HSN token, and add those lines to the last row's column (2)."""
    qa, qb = span
    mf = re.search(r"\[\s*F\s*\.?\s*No|\n\s*Note\s*:", text[qa:qb])
    if mf:
        # a quote whose closing mark was never printed runs on into the file number; it ends before it
        qb = qa + len(text[qa:qa + mf.start()].rstrip())
        span = (qa, qb)
        collapsed_q = G.norm_space(text[qa:qb])
    rows = _orig_quote_rows(text, span, collapsed_q, no_sno)
    for r in rows:
        # column (2) run on below the closing quote ("Any" / "chapter") lands after the ';' that ended the quote
        m = re.match(r"(.*\S)\s*;\s*(\S.*)$", r["description"])
        if m and all(G.hsn_token(t) for t in m.group(2).split()) and re.search(r"\d|chapter", m.group(2), re.I):
            r["hsn"], r["description"] = G.norm_space(r["hsn"] + " " + m.group(2)), m.group(1)
    le = text.find("\n", qb)
    rest = text[le + 1:].split("\n") if le >= 0 else []
    grh, mine = 0, []
    for l in rest[:6]:
        if not l.strip() or re.match(r"^\s*(?:\(\w+\)|[A-Za-z]\.\s|\d\.\s)", l):
            break
        if not all(G.hsn_token(t) for t in l.split()):
            break
        mine.append(l.strip())
    for l in mine:
        if G.hsn_like(l):
            grh += 1
        else:
            break
    if rows and len(mine) > grh and any(G.hsn_like(l) for l in mine[grh:]):
        rows[-1]["hsn"] = G.norm_space(rows[-1]["hsn"] + " " + " ".join(mine[grh:]))
    return rows


def _read_amendment(nid, notif, target):
    am = _orig_read(nid, notif, target)
    am["clauses"] = fix_clauses(am["clauses"])
    return am


def page_line_corrigendum(nid, n, base, unapplied):
    """G.page_line_corrigendum, plus the items it passes over when the page is named once before them
    ("at page 175,-(i) in line 42, for X read Y; (ii) in line 42, ...")."""
    rest = G.page_line_corrigendum(nid, n, base, unapplied)
    t = G.norm_space(G.pdf_text(n["file"]))
    mp = re.search(r"at\s+page\s+(\d+)\s*,?\s*-?", t)
    out = []
    for it in rest:
        parts = re.split(r"\s*(?=\((?:[ivxl]+)\)\s*in\s+line\s+\d+)", it)
        hit = [x.strip() for x in parts if re.match(r"\((?:[ivxl]+)\)\s*in\s+line\s+\d+", x.strip())]
        if mp and hit:
            for x in hit:
                unapplied.append({"by": nid, "effective": n["date"], "instruction": f"at page {mp.group(1)}, {x}",
                                  "reason": "refers to a Gazette page and line, which the schedule as read does not "
                                            "carry"})
        else:
            out.append(it)
    return out


def page_line_by_words(H, nid, base, base_text, d, basis, unapplied, applied, cols, put):
    """A corrigendum item that points at a Gazette page and line ("at page 315, in line 37, for X read Y" / "omit X")
    is applied only when the words X occur exactly once in the whole notification as issued and exactly once in the
    rows in force (one row, one column). The page and line themselves are not checked. Otherwise it stays unapplied."""
    full = G.nq(G.norm_space(base_text))
    for u in [u for u in unapplied if u["by"] == nid and "Gazette page" in u["reason"]]:
        ins = u["instruction"]
        pairs = [(a, b) for a, b in re.findall(r"for\s+[“\"]([^”\"]+)[”\"]\s*,?\s*read\s+[“\"]([^”\"]+)[”\"]", ins)]
        pairs += [(a, "") for a in re.findall(r"\bomit\s+[“\"]([^”\"]+)[”\"]", ins)]
        if not pairs:
            continue
        done, why = [], None
        for x, y in pairs:
            xq = G.nq(x)
            n_full = len(re.findall(G.loose(xq), full))
            hits = []
            for k in H.current:
                if k[0] != base:
                    continue
                v = H.current[k]
                for c, field in cols.items():
                    sp, how = G.find_once(G.nq(v[field] or ""), xq)
                    sp = sp if how != "ignoring case" else []
                    hits += [(k, c, field, s) for s in sp]
            if n_full != 1 or len(hits) != 1:
                why = (f"refers to a Gazette page and line; the words “{x}” occur {n_full} time(s) in the notification "
                       f"as issued and {len(hits)} time(s) in the rows in force, so they do not locate one entry")
                break
            done.append((hits[0], xq, G.nq(y)))
        if why:
            u["reason"] = why
            continue
        for (k, c, field, (sa, sb)), xq, y in done:
            v = H.current[k]
            cur = G.nq(v[field])
            new = G.norm_space(re.sub(r"\s+([,;.\]])", r"\1", cur[:sa] + y + cur[sb:]))
            put(k, field, new, ins)
            H.rows[k][-1]["located_by"] = ("words found once in the notification as issued and once in the rows in "
                                           "force; Gazette page and line not checked")
            applied.append({"by": nid, "op": f"corrigendum_words_column_{c}", "key": list(k)})
        u["_drop"] = True
    unapplied[:] = [u for u in unapplied if not u.pop("_drop", False)]


def run(notifs, bases, unapplied, applied, log, skipped):
    """Apply the chain of each base in turn; the second base supersedes the first on its commencement."""
    G.read_amendment = _read_amendment
    G.quote_rows = _quote_rows
    for b in bases:
        G.RATES[b] = {SCHED: "Nil"}
    H = G.History()
    texts = {}
    checks, chains, starts = {}, {}, {}
    for i, b in enumerate(bases):
        n = notifs[b]
        if i == 0:
            starts[b] = (D0, "date of commencement stated in the notification (1 July 2017); issued 28 June 2017")
        else:
            starts[b] = G.effective(n, G.norm_space(G.pdf_text(n["file"])))
    for i, b in enumerate(bases):
        d, basis = starts[b]
        for k in list(H.current):
            H.end(k, d)
        rows, checks[b] = load_base(notifs, b)
        for r in rows:
            H.start((b, SCHED, r["sno"]), b, SCHED, r["hsn"], r["description"], d, b,
                    "original Schedule" if i == 0 else f"Schedule of {b} (supersedes {bases[0]})", basis)
        if i == 0:
            original = {k: dict(v) for k, v in H.current.items()}
        chains[b] = amendment_chain(notifs, b, texts)
        nxt = starts[bases[i + 1]][0] if i + 1 < len(bases) else None
        ids, _ = chains[b]
        for nid in ids:
            n = notifs[nid]
            if nid.startswith("Corrigendum"):
                d, basis = G.corrigendum_effective(n)
                if not n.get("file"):
                    unapplied.append({"by": nid, "effective": iso(d), "instruction": "(whole corrigendum)",
                                      "reason": "no PDF of this corrigendum in sources/gst/notifications"})
                    log.append({"id": nid, "date": n["date"], "effective": iso(d), "date_basis": basis, "applied": 0,
                                "corrigendum": True, "no_pdf": True})
                    continue
                rest = page_line_corrigendum(nid, n, b, unapplied)
                base = b

                def put(k, field, new, ins, d=d, basis=basis, nid=nid):
                    v = H.current[k]
                    hsn, desc = (new, v["description"]) if field == "hsn" else (v["hsn"], new)
                    H.start(k, k[0], k[1], hsn, desc, d, nid, ins[:400], basis)
                page_line_by_words(H, nid, b, G.pdf_text(notifs[b]["file"]), d, basis, unapplied, applied,
                                   {"2": "hsn", "3": "description"}, put)
                if any(re.search(r"S\.\s*No", x) for x in rest):
                    G.apply_notification(H, nid, n, b, unapplied, applied, log, d, basis, corrigendum=True)
                else:
                    log.append({"id": nid, "date": n["date"], "effective": iso(d), "date_basis": basis, "applied": 0,
                                "corrigendum": True})
                continue
            d, basis = G.effective(n, texts.get(nid) or G.norm_space(G.pdf_text(n["file"])))
            if nxt and d >= nxt:
                unapplied.append({"by": nid, "effective": iso(d), "instruction": "(whole notification)",
                                  "reason": f"takes effect after {b} was superseded"})
                continue
            G.apply_notification(H, nid, n, b, unapplied, applied, log, d, basis)
    return H, original, checks, {b: c[1] for b, c in chains.items()}, starts


def iso(d):
    return d.isoformat() if d else None


def on(H, day):
    out = {}
    for k, vs in H.rows.items():
        for v in vs:
            if v["from"] <= day and (v["to"] is None or v["to"] >= day):
                out[k] = v
    return out


def first_day_check(H, original, log, applied, day, base):
    cur = on(H, day)
    same, changed = 0, []
    for k in set(original) | set(cur):
        o, v = original.get(k), cur.get(k)
        if o and v and (o["hsn"], o["description"]) == (v["hsn"], v["description"]):
            same += 1
        else:
            changed.append({"key": "|".join(k), "by": v["by"] if v else None, "original": bool(o),
                            "in_force_that_day": bool(v)})
    same_day = {x["id"] for x in log if x.get("effective") == day}
    leaks = [c for c in changed if c["by"] not in same_day | {base, None}]
    leaks += [c for c in changed if c["by"] is None and
              not any(a.get("key") == c["key"].split("|") and a["by"] in same_day for a in applied)]
    return {"original_rows": len(original), "equal_on_" + day: same, "differ": changed,
            "differences_not_explained_by_an_amendment_in_force_that_day": leaks, "ok": not leaks}


def tokens(hsn):
    h = re.sub(r"[\[(](?:other\s+than|except|excluding)[^\])]*[\])]", " ", hsn or "", flags=re.I)
    return [t.replace(" ", "") for t in re.findall(r"(?<!\d)\d{2,4}(?:\s\d{2}){0,3}(?!\d)", h)]


def covers(hsn, code):
    return any(code.startswith(t) or t.startswith(code) for t in tokens(hsn))


def version_out(v, base):
    return {"base": base, "from": v["from"], "to": v["to"], "hsn": v["hsn"], "description": v["description"],
            "condition": condition_of(v["description"]), "by": v["by"], "clause": v["clause"],
            "date_basis": v["date_basis"],
            **{x: v[x] for x in ("also_by", "renumbered_from", "column_found_by_words", "words_matched") if x in v}}


def main():
    notifs = {n["id"]: n for n in json.load(open(BUILD / "gst-notifications.json"))}
    succ = find_successor(notifs, BASE1)
    bases = [BASE1] + [s["id"] for s in sorted(succ, key=lambda s: s["date"])][:1]
    unapplied, applied, log, skipped = [], [], [], []
    H, original, checks, completeness, starts = run(notifs, bases, unapplied, applied, log, skipped)
    first = first_day_check(H, original, log, applied, D0.isoformat(), BASE1)

    # rows keyed by S. No.: the S. No. of 2/2017 and of its successor are different serial numbers, so each base
    # keeps its own key
    rows_out = []
    for k in sorted(H.rows, key=G.sort_key):
        rows_out.append({"base": k[0], "sno": k[2], "versions": [version_out(v, k[0]) for v in H.rows[k]]})

    def history_of(code, word=None):
        out = []
        for r in rows_out:
            if any(covers(v["hsn"], code) and (word is None or re.search(word, v["description"], re.I))
                   for v in r["versions"]):
                out.append({"base": r["base"], "sno": r["sno"],
                            "versions": [{x: v[x] for x in ("from", "to", "hsn", "by", "date_basis")}
                                         | {"description": v["description"][:240]} for v in r["versions"]]})
        return out

    spot = {"0401 fresh milk": history_of("0401", r"milk"),
            "9619 sanitary napkins": history_of("9619"),
            "30 gene therapy (2/2025-Central Tax (Rate))": [r for r in history_of("30") if any(
                "Gene" in v["description"] for v in r["versions"])],
            "1211 psyllium (3/2026-Central Tax (Rate))": [r for r in history_of("1211") if any(
                "syllium" in v["description"] for v in r["versions"])]}
    succ_info = {s["id"]: s | {"in_force_from": iso(starts[s["id"]][0]) if s["id"] in starts else None,
                               "date_basis": starts[s["id"]][1] if s["id"] in starts else None} for s in succ}
    out = {
        "about": "CGST goods exemption Schedule (whole exemption from central tax on intra-State supplies): "
                 f"{BASE1} from 1 July 2017 with its amendments applied in order of issue, then its successor "
                 "from that notification's commencement with its own amendments. Versions are inclusive date "
                 "ranges; to=null means in force. Only mechanically applicable instructions are applied (engine "
                 "of tools/gst_rate_history.py); the rest are listed in 'unapplied'. 'condition' is the entry's own "
                 "words from 'subject to' onward; neither notification has a condition column.",
        "bases": {b: {"date": notifs[b]["date"], "in_force_from": iso(starts[b][0]), "date_basis": starts[b][1],
                      "numbering_check": checks[b]} for b in bases},
        "successor_of_2_2017": succ_info,
        "amended_by_check": completeness,
        "counts": {"rows": len(rows_out), "versions": sum(len(r["versions"]) for r in rows_out),
                   "amendments_applied": len(applied), "unapplied": len(unapplied), "notifications_read": len(log)},
        "check_1_july_2017_equals_original": first,
        "notifications": log,
        "effective_out_of_issue_order": [x["id"] for i, x in enumerate(log) if any(
            y["effective"] > x["effective"] for y in log[:i] if y.get("effective") and x.get("effective"))],
        "unapplied": unapplied,
        "spot_checks": spot,
        "rows": rows_out,
    }
    OUT.write_text(json.dumps(out, ensure_ascii=False, indent=1))
    print(json.dumps({"counts": out["counts"], "first_day_ok": first["ok"], "successor": succ_info,
                      "completeness": completeness, "bases": out["bases"]}, indent=1, ensure_ascii=False))


if __name__ == "__main__":
    sys.exit(main())
