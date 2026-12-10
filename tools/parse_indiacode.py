"""Split an India Code consolidated PDF (pdftotext -layout) into sections. Used for the repealed codes (IPC, CrPC,
Indian Evidence Act), whose text is needed only to read what a cited section was about and to match it to its
successor. Footnotes (amendment notes) are dropped; the text is not exact enough to quote from.

    python3 tools/parse_indiacode.py src/old/ipc.txt build/old/ipc.json --id ipc --title "Indian Penal Code, 1860"
"""
import argparse, json, re

ap = argparse.ArgumentParser()
ap.add_argument("src"); ap.add_argument("out"); ap.add_argument("--id", required=True); ap.add_argument("--title", required=True)
ap.add_argument("--plain", action="store_true", help="Gazette layout: the text is the main column only (tools/pdfcol.py), "
                "the headings were side notes, and a section starts at a line \"12. (1) Words\" or \"12. Words\"")
ap.add_argument("--supplement", help="civictech-India JSON of the same code: fills sections the PDF lacks and replaces older text")
a = ap.parse_args()

FOOT = re.compile(r"^ ?\d{1,3}\.\s+(?:Subs|Ins|Omitted|Rep|The words?|Added|Cl|Renumbered|Sub-s|Sub-sections?|S\.|Section|Certain|For|Now|Prior|Vide|See|This|These|Am|Earlier|Clause|Proviso|Explanation|Illustration)\b")
HEAD = re.compile(r"^\s{0,14}(?:\d{0,2}\*?\[)?(\d{1,3})([A-Z]{0,3})\.\s+([A-Z\"“'][^\n]{1,200}?)(?:\.?\s?[-—–―]{1,2}|\.—|\.--)(.*)$")
ARR_END = re.compile(r"^\s*(?:ACT NO\.|THE INDIAN PENAL CODE\s*$|PRELIMINARY\s*$)")

# A section's own first line ("15. Certain provisions not to apply.—…"): a heading then a dash. Footnotes have none.
SECHEAD = re.compile(r"^\s?\d{1,3}[A-Z]{0,3}\.\s+[A-Z][^.“”\"]{2,150}?\.?\s?(?:[—–―]|--)")
pages = open(a.src, encoding="utf-8").read().split("\f")
lines = []
for pg in pages:
    for ln in pg.splitlines():
        if FOOT.match(ln) and not SECHEAD.match(ln):
            # a footnote; the text after a wide gap on the same line is the body going on ("…s. 3.    7. Purposes …")
            rest = re.search(r"\S\s{3,}(\S.*)$", ln)
            if rest and not FOOT.match(rest.group(1)):
                lines.append("   " + rest.group(1))
            continue
        if re.match(r"^\s*\d+\s*$", ln) or re.match(r"^\s*\d{1,3}[A-Z]{0,3}\.\s*$", ln):
            continue                                    # page number, marginal section number
        # an omitted or repealed section: "81. [Transitional provisions.] Omitted by …" has no dash after its heading
        ln = re.sub(r"^(\s{0,14}\d{1,3}[A-Z]{0,3}\.\s*\[[^\]]{2,200}\])\s*(?=Omitted|Rep\.|Repealed)", r"\1.— ", ln)
        lines.append(ln)

# The body starts after the arrangement of sections, at the line "ACT NO. ..."
start = next((i for i, l in enumerate(lines) if re.search(r"ACT NO\.", l)), None)
if start is None:
    # India Code PDFs set "ACT NO." in small caps ("A CT N O."): the body starts at "An Act …" / "BE it enacted"
    # after the arrangement of sections
    arr = next((i for i, l in enumerate(lines) if re.search(r"ARRANGEMENT OF SECTIONS", l)), 0)
    start = next(i for i, l in enumerate(lines) if i > arr and re.match(r"\s*(?:An Act\b|B\s?E it enacted|WHEREAS)", l, re.I))
body = "\n".join(lines[start:])
# The sections end where the Schedules begin: a line that is only "THE SCHEDULE" / "THE FIRST SCHEDULE" / "SCHEDULE I".
# Rows of a Schedule's table, and the Statutes of a University Act, are numbered too and must not be read as sections.
# The cut is made only when the sections before it already reach the last one the Arrangement of Sections lists.
SCH = re.compile(r"^[ \t]*(?:\d{0,2}\[)?(?:THE[ \t]+)?(?:[A-Z]+[ \t]+)?SCHEDULE(?:[ \t]+[IVX\d]+)?[ \t]*\.?\]?[ \t]*$", re.M)
arr_i = next((i for i, l in enumerate(lines[:start]) if re.search(r"ARRANGEMENT OF SECTIONS", l)), None)
def head_words(h):
    return tuple(re.findall(r"[a-z]{3,}", h.lower())[:3])


# The Arrangement of Sections names each section: a number read as a misprint must carry the heading listed there
arr_heads = {m.group(1): head_words(m.group(2)) for l in (lines[arr_i:start] if arr_i is not None else [])
             if (m := re.match(r"\s*(\d{1,3})\.\s+(.+)", l))}
arr_max = max([int(m.group(1)) for l in lines[arr_i:start] if (m := re.match(r"\s*(\d{1,3})[A-Z]{0,3}\.\s", l))] or [0]) \
    if arr_i is not None else 0
# A head: optional "1*[" or "[", the number, the heading (up to 4 lines), then ".--" / ".—" / "—".
HEADS = re.compile(r"^[ \t]{0,14}(?:\d{0,2}\*\[?|\d{0,2}\[)?(\d{1,3})([A-Z]{0,3})\.(?:[ \t]+|(?=[A-Z\[]))([A-Z\"“'\[][^\n]*?(?:\n[^\n]*?){0,3}?)"
                   r"(?:\.?[ \t]*[-—–―]{2}|\.?[ \t]*[—–―]|\.-|\.?[ \t]*:[ \t]*[-—–]|[ \t]+-[ \t]+(?=\(|[A-Z\"“]))", re.M)
if a.plain:
    # no heading in the column: group 3 is empty, and the section's words start right after the number
    HEADS = re.compile(r"^[ \t]{0,6}(?:\d{0,2}\[)?(\d{1,3})([A-Z]{0,3})\.[ \t]+()(?=\(1\)|[A-Z\"“])", re.M)
secs, last, marks, misprints = [], (0, ""), [], []
starts = [0] + [i + 1 for i, c in enumerate(body) if c == "\n"]
for m in filter(None, (HEADS.match(body, i) for i in starts)):   # every line start: a rejected match hides nothing
    key = (int(m.group(1)), m.group(2))
    if "\n\n" in m.group(3):
        continue
    want = str(last[0] + 1)
    # A number one digit off is read as a misprint only if the Arrangement of Sections gives this heading to the number
    # that falls here (without an Arrangement: only a number below the last one). Otherwise a footnote or table row
    # would be read as the next section and shift every section after it.
    if key <= last and len(m.group(1)) == len(want) and (arr_heads.get(want) == head_words(m.group(3))
                                                          if arr_heads else int(m.group(1)) < last[0]) and sum(x != y for x, y in zip(m.group(1), want)) == 1 \
            and not m.group(2):
        misprints.append(f"printed {m.group(1)} where {want} falls: read as {want}")
        key = (int(want), "")                         # a misprinted number (IPC: "320." for 330)
    if key > last and key[0] - last[0] <= 12:
        marks.append((m, key)); last = key
if arr_max:
    for sch in SCH.finditer(body):
        before = [k for m, k in marks if m.start() < sch.start()]
        if before and before[-1][0] >= arr_max:
            marks = [(m, k) for m, k in marks if m.start() < sch.start()]
            break
for i, (m, key) in enumerate(marks):
    end = marks[i + 1][0].start() if i + 1 < len(marks) else len(body)
    secs.append({"num": str(key[0]) + key[1], "heading": re.sub(r"\s+", " ", m.group(3)).strip(" .*"),
                 "text": body[m.end():end]})
for s in secs:
    s["text"] = re.sub(r"\s+", " ", s["text"]).strip()
    s["src"] = "pdf"
if a.supplement:
    # The India Code PDF of the IPC predates the 2013 and 2018 amendments (no s.166A, 354A-D, 376AB-376E; old s.370).
    # A later unofficial consolidation (civictech-India, 2021) supplies those sections; it is used only to read what a
    # section is about, never quoted.
    have = {x["num"]: x for x in secs}
    words = lambda h: set(re.findall(r"[a-z]{3,}", h.lower()))
    for x in json.load(open(a.supplement, encoding="utf-8")):
        n = str(x["Section"]).strip()
        t = re.sub(r"\s+", " ", x["section_desc"]).strip()
        rec = {"num": n, "heading": x["section_title"].strip(), "text": t, "src": "civictech"}
        if n not in have:
            secs.append(rec)
        elif not rec["heading"].startswith("Rep") and len(words(have[n]["heading"]) & words(rec["heading"])) * 2 \
                < min(len(words(have[n]["heading"])), len(words(rec["heading"]))):
            have[n].update(rec)                     # the heading changed: the PDF has the old text
    key = lambda s: (int(re.match(r"\d+", s["num"]).group()), s["num"])
    secs.sort(key=key)
for s in secs:
    s["repealed"] = bool(re.match(r"\[?\s*(?:Rep\.|Repealed|Omitted)", s["heading"]) or re.match(r"\[?(?:Rep\.|Repealed)", s["text"]))
listed = [m.group(1) for l in (lines[arr_i:start] if arr_i is not None else [])
          if (m := re.match(r"\s*(\d{1,3}[A-Z]{0,3})\.\s", l))]
json.dump({"id": a.id, "act": a.title, "source": a.src, "misprints": misprints, "listed": listed, "sections": secs}, open(a.out, "w", encoding="utf-8"),
          ensure_ascii=False, indent=1)
print(a.id, len(secs), "sections; last", secs[-1]["num"] if secs else None, misprints)
