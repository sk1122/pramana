"""Load the Constitution of India from the Legislative Department's English edition into JSON.

    python3 tools/load_constitution.py sources/constitution/coi.txt build/constitution.json

coi.txt is `pdftotext -layout` of "The Constitution of India 2026 (English Version)" [As on 10th September, 2026],
https://www.legislative.gov.in/static/uploads/2025/07/95ef471035ee0b5e4e5b1cac3d3584c1.pdf
(sha256 c2e0f5f7a670d362038190d6792a688a37c25b3918b62f924cb7fe7444ae2608).

Each page is cleaned of its running head, page number and footnotes; footnotes are kept per article (the amendment
history: "Ins. by the Constitution (...) Act, ..., s. 2 (w.e.f. ...)"). Articles are split at their headings
("14. Equality before law.—") in ascending order, checked against the table of contents; each article's words are
split into clauses with the same rules as the Acts (tools/load_corpus.py).
"""
import json, re, sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from load_corpus import parse_section  # noqa: E402

SRC = "https://www.legislative.gov.in/static/uploads/2025/07/95ef471035ee0b5e4e5b1cac3d3584c1.pdf"
ASON = "2026-09-10"
text = open(sys.argv[1], encoding="utf-8").read()
pages = text.split("\f")

NUM = r"\d{1,3}(?:-?[A-Z]){0,3}"
FOOT = re.compile(r"^ ?(\d{1,2})\.?\s*(?=[A-Z“\"(]|\*\*[A-Z])")
STAR = re.compile(r"^\s{0,12}(?:\uf02a+|\*)\s?(?=[A-Z“\"])")
LONE_STAR = re.compile(r"^\s{0,12}\uf02a+\s*$")
FOOTWORDS = re.compile(r"^ ?(?:1\.?\s*(?:Ins\.|Subs\.|Added|Omitted|The words|Arts?\.|Cls?\.|Sub-|See |Renumbered|Certain|"
                       r"Inserted|Substituted|Rep\.)|\*+\s?See\b)")


def key(n):
    m = re.fullmatch(r"(\d+)([A-Z]*)", n.replace("-", ""))
    return (int(m.group(1)), m.group(2))


# --- table of contents: the articles in force, in order -------------------------------------------------------
toc_end = next(i for i, p in enumerate(pages) if re.search(r"^\s*THE CONSTITUTION OF INDIA\s*$", p, re.M)
               and re.search(r"WE, THE PEOPLE OF INDIA", p))
toc = []
for p in pages[:toc_end]:
    for m in re.finditer(rf"^\s{{0,4}}(\[?)(\d{{1,3}}(?:-?[A-Z]){{0,3}})\s?\.\s+(\S.*)$", p, re.M):
        toc.append((m.group(2).replace("-", ""), bool(m.group(1)) or "Omitted" in m.group(3)))
# the contents also list Schedule paragraphs after the articles; keep the run up to article 395
toc = toc[:next(i for i, (n, _) in enumerate(toc) if n == "395") + 1]
toc_omitted = [n for n, o in toc if o]
toc = [n for n, o in toc if not o]

# --- clean the body pages ---------------------------------------------------------------------------------------
body = []                                       # (page index, line)
notes = {}                                      # page index -> {n: text}
carry = False                                   # inside a footnote running over pages
for pi in range(toc_end, len(pages)):
    lines = pages[pi].split("\n")
    # running head: "7    THE CONSTITUTION OF INDIA" and "(Part III.—Fundamental Rights)"
    while lines and (not lines[0].strip() or re.match(r"^\s*\d*\s*THE CONSTITUTION OF INDIA\s*\d*\s*$", lines[0])
                     or re.match(r"^\s*\((Part|Schedule|\w+ Schedule|Appendix)[^)]*\)\s*$", lines[0], re.I)):
        lines.pop(0)
    while lines and (not lines[-1].strip() or re.fullmatch(r"\s*\d{1,3}\s*", lines[-1])):
        lines.pop()
    # a footnote that runs on over whole pages ("(Foot-note Continue)"): those pages are footnote up to the line
    # that closes the quoted text ("...for his consideration.”."); the text joins the last note before it
    if lines and re.match(r"^\s*\(Foot-?\s*note\s+Cont", lines[0], re.I) or carry:
        lines = lines[1:] if not carry else lines
        closes = [i for i, l in enumerate(lines) if re.search(r"”\s*\.\s*$", l)]
        close = None
        for c in closes:
            after = next((l for l in lines[c + 1:] if l.strip()), "")
            close = c
            if not re.match(r"^\s*(After|In|Paragraph|For)\b.*(inserted|amended|substituted|application)", after):
                break
            close = None                    # the note goes on: "After paragraph 3A, the following ... inserted"
        upto = len(lines) if close is None else close + 1
        last = max(notes)
        k = max((x for x in notes[last] if x != "*"), default="*")
        notes[last][k] = notes[last].get(k, "") + " " + " ".join(l.strip() for l in lines[:upto] if l.strip())
        carry = close is None
        lines = lines[upto:]
        while lines and not lines[0].strip():
            lines.pop(0)
    # footnotes: the last block starting "1. " at the margin after a blank line, or a line that reads as a
    # footnote ("1. Ins. by", "1 Subs. by", "* See Appendix II") even with no blank line before it
    cut = None
    for i in range(len(lines) - 1, 0, -1):
        if (FOOT.match(lines[i]) and FOOT.match(lines[i]).group(1) == "1" and not lines[i - 1].strip()) or \
                FOOTWORDS.match(lines[i]):
            cut = i
            break
    # a star note ("✱ Cl. (4) shall stand substituted by ... (date yet to be notified)") starts a footnote block too
    def star_at(i):
        if STAR.match(lines[i]):
            return not lines[i - 1].strip() or "\uf02a" in lines[i]
        # a star alone on its line, then the note's words: "✱" / "Cl. (4) shall stand substituted ..."
        return bool(LONE_STAR.match(lines[i])) and i + 1 < len(lines) and \
            bool(re.match(r"^\s{0,12}(?:Cl|Sub|Art|The|Omitted|Ins|Subs|See)\b", lines[i + 1]))
    star = next((i for i in range(1, len(lines)) if star_at(i)), None)
    if star is not None and (cut is None or star < cut):
        cut = star
    if cut is not None:
        cur = None
        notes[pi] = {}
        for l in lines[cut:]:
            m = FOOT.match(l)
            if STAR.match(l) or LONE_STAR.match(l):
                cur = "*"
                notes[pi][cur] = (notes[pi].get(cur, "") + " " + STAR.sub("", l).replace("\uf02a", "")).strip()
            elif m and FOOTWORDS.match(l) or m and (cur is None or cur == "*" or int(m.group(1)) == cur + 1):
                cur = int(m.group(1))
                notes[pi][cur] = l[m.end() - 1:].strip()
            elif cur is not None and l.strip():
                notes[pi][cur] += " " + l.strip()
        lines = lines[:cut]
    for l in lines:
        body.append((pi, l))

# a footnote marker on a line of its own before "[" ("        1\n          [(4) Nothing"): join it to the next line
joined = []
for pi, l in body:
    if joined and re.fullmatch(r"\s*\d{1,2}(\s+\d{1,2})*\s*", joined[-1][1]) and l.strip()[:1] in "[*":
        mark = joined.pop()[1].split()
        l = re.sub(r"^(\s*)", lambda m: m.group(1) + "".join(f"{k}" for k in mark), l, count=1)
    joined.append((pi, l))
body = joined

# --- the end of the articles: the First Schedule ------------------------------------------------------------------
end = next(i for i, (_, l) in enumerate(body) if re.match(r"^\s*\d{0,2}\s*\[?FIRST SCHEDULE\s*$", l))
sched_lines = body[end:]
body = body[:end]

# --- split articles ---------------------------------------------------------------------------------------------
HEAD = re.compile(rf"^\s+(?:[\d*]{{0,2}}\s*\[)?\s*({NUM})\.\s*(\d{{0,2}}\[?[A-Z][^—]*?)(?:\.?\]?\.?)?\s*(?:—|–|--|(?<=\.)-)")
HEAD_START = re.compile(rf"^\s+(?:[\d*]{{0,2}}\s*\[)?\s*({NUM})\.\s+\d{{0,2}}\[?[A-Z]")
part = chapter = ""
arts = []
prev = (0, "")
i = 0
while i < len(body):
    pi, l = body[i]
    s = l.strip()
    mp = re.fullmatch(r"(?:\d{1,2}\s*\[?)?PART\s+([IVXL]+[A-Z]?)\]?", s)
    if mp:
        part, chapter = mp.group(1), ""
        i += 1
        continue
    mc = re.fullmatch(r"(?:\d{1,2}\s*\[?)?CHAPTER\s+([IVXL]+[A-Z]?)\.?\s*[—–-]?.*", s)
    if mc and s.upper() == s:
        chapter = mc.group(1)
        i += 1
        continue
    hs = HEAD_START.match(l)
    if hs and key(hs.group(1)) > prev and key(hs.group(1))[0] <= prev[0] + 15:
        # the heading may run over up to three lines before ".—"
        joined_head = " ".join(x.strip() for _, x in body[i:i + 4])
        hm = HEAD.match("  " + joined_head)
        if hm:
            n = hm.group(1)
            prev = key(n)
            arts.append({"num": n.replace("-", ""), "raw": n, "part": part, "chapter": chapter, "page": pi, "lines": [(pi, l)]})
            i += 1
            continue
    # a centred group heading ("Right to Equality", "CITIZENSHIP"): not part of any article
    small = {"of", "and", "the", "to", "in", "between", "for", "its", "or", "on", "with", "a", "an", "by", "within"}
    title_case = s and all(w[:1].isupper() or w in small for w in re.findall(r"[A-Za-z][\w’'-]*", s))
    # ... but never a line that carries on a sentence: the line before it ends mid-sentence
    before = next((x.strip() for _, x in reversed(arts[-1]["lines"]) if x.strip()), "") if arts else ""
    mid = before and not re.search(r"[.;:—\-\]*\uf02a]\s*$", before) and not re.fullmatch(r"[\d\s*\uf02a\[\]]+", s) and not before.isupper() and not re.fullmatch(r"[\d\s*]+", before)
    # (a proviso or Explanation set deep after a colon is the article's words, never a heading)
    prov = re.match(r"^[\d*]{0,3}\s*\[?\s*(?:Provided|Explanation)\b", s)
    if not mid and not prov and ((re.match(r"^\s{14,}\S", l) and len(s) < 90 and not re.search(r"[.;:,—\-]$", s) and
                     not re.match(r"^[\d*]{0,3}\s*\[?\(", s)) or
                    (re.match(r"^\s{8,}\S", l) and len(s) < 90 and title_case and not re.search(r"[.;:—\-]$", s)
                     and not HEAD_START.match(l) and not re.match(r"^[\d*]{0,3}\s*\[?\(", s))):
        i += 1
        continue
    if arts:
        arts[-1]["lines"].append((pi, l))
    i += 1

# --- each article: heading, clauses, notes ------------------------------------------------------------------------
out = []
for a in arts:
    raw = "\n".join(l for _, l in a["lines"])
    flat = re.sub(r"\s+", " ", raw).strip()
    m = re.match(rf"(?:[\d*]{{0,2}}\s*\[)?\s*{re.escape(a['raw'])}\.\s*(.*?)\.?\]?\.?\s*(?:—|–|--|(?<=\.)-)\s*", flat)
    heading = re.sub(r"^\d{0,2}\[|\]$", "", m.group(1)).strip() if m else ""
    omitted = bool(re.match(r"\s*Omitted\b", flat[m.end():] if m else "")) or bool(
        re.search(r"\bArticles? [\d, and]+ subs\. by articles?\b", flat[:300])) or bool(
        re.match(rf"(?:[\d*]{{0,2}}\s*\[)?\s*{re.escape(a['raw'])}\.\s*\*", flat))
    # notes cited in this article: markers "1[", "2*", lone numbers joined above, on the pages it spans
    pages_of = sorted({pi for pi, _ in a["lines"]})
    marks = set()
    for pi, l in a["lines"]:
        for mk in re.finditer(r"(?<![\w(])(\d{1,2})(?=\s*[\[*])", l):
            marks.add((pi, int(mk.group(1))))
    hist = [notes[pi][k] for pi, k in sorted(marks) if pi in notes and k in notes[pi]]
    hist += [notes[pi]["*"] for pi in pages_of if "*" in notes.get(pi, {})
             and any(pj == pi and re.search(r"[\uf02a]|\*\s*\[", l) for pj, l in a["lines"])]
    # the words: drop the number and heading, then split
    words = re.sub(rf"^\s*(?:[\d*]{{0,2}}\s*\[)?\s*{re.escape(a['raw'])}\.", "", raw.lstrip(), count=1)
    if m:   # the heading may run over lines: cut at the first dash after it
        d = re.search(r"(?:—|–|--|(?<=\.)-)", words[:len(m.group(1)) + 60])
        if d:
            words = words[d.end():]
    words = re.sub(r"(?m)^\s*(?:\d{1,2}\s*\[?)?(PART|CHAPTER)\b.*$", "", words)
    words = re.sub(r"\s+[\d\uf02a*]{1,4}\s*$", "", words)       # a marker left at the end of the article
    subs = [] if omitted else parse_section("", "", words)
    out.append({"num": a["num"], "heading": heading, "part": a["part"], "chapter": a["chapter"],
                "omitted": omitted, "notes": hist, "subs": subs,
                "text": flat})

# articles omitted with their whole Part print no heading in the body ("[PART VII.—Omitted]"); the contents list
# still names them ("[238. Omitted.]")
for n in toc_omitted:
    if n not in [a["num"] for a in out]:
        k = next((i for i, a in enumerate(out) if key(a["num"]) > key(n)), len(out))
        out.insert(k, {"num": n, "heading": "", "part": out[k - 1]["part"] if k else "", "chapter": "", "omitted": True,
                       "notes": ["omitted with its Part; listed as omitted in the contents"], "subs": [], "text": ""})
nums = [a["num"] for a in out]
missing = [n for n in toc if n not in nums]
extra = [a["num"] for a in out if a["num"] not in toc and not a["omitted"]]
doc = {"id": "constitution", "act": "The Constitution of India", "as_on": ASON, "source": SRC,
       "toc": toc, "sections": out, "schedule_text": "\n".join(l for _, l in sched_lines)}
Path(sys.argv[2]).parent.mkdir(parents=True, exist_ok=True)
json.dump(doc, open(sys.argv[2], "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print(f"{len(out)} articles ({sum(a['omitted'] for a in out)} omitted), {sum(len(a['subs']) for a in out)} "
      f"subdivisions; contents list {len(toc)}; missing from body {missing[:20]}; not in contents {extra[:20]}")


# --- Schedules: numbered items (entries, paragraphs) in ascending order ------------------------------------------------
ORD = ["FIRST", "SECOND", "THIRD", "FOURTH", "FIFTH", "SIXTH", "SEVENTH", "EIGHTH", "NINTH", "TENTH", "ELEVENTH",
       "TWELFTH"]
slines = doc.pop("schedule_text").split("\n")
app = next(i for i, l in enumerate(slines) if re.match(r"^\s*APPENDIX I\s*$", l))
slines = slines[:app]
starts = [(i, ORD.index(m.group(1)) + 1) for i, l in enumerate(slines)
          if (m := re.match(r"^\s*(?:[\d*]{0,2}\s*\[)?(" + "|".join(ORD) + r") SCHEDULE\s*$", l))]
ITEM = re.compile("^\\s{2,}(?:[\\d*\uf02a]{0,2}\\s*\\[\\s*)*[\uf02a*“\"]?(\\d{1,3}[A-Z]{0,2})\\s?(?:\\.\\]?(?:\\s|$|(?=\\*))|(?=\\*))(.*)$")


def items(lines, headed=False):
    """Numbered items in ascending order; a footnote marker fused to the number ("21." for marker 2 + "1.") is
    read off when the plain number would break the order. In the paragraph Schedules (Fifth, Sixth, Tenth) each
    paragraph's heading is taken off and its words split into sub-paragraphs with the same rules as articles."""
    out, prev = [], (0, "")
    for l in lines:
        st = l.strip()
        if re.fullmatch(r"(?:\d{0,2}\[)?PART [A-Z]{1,3}\]?|[^a-z]*[A-Z]{4,}[^a-z]*", st) and not re.search(r"\d\.", st):
            continue                        # "PART B", "ADMINISTRATION AND CONTROL OF SCHEDULED AREAS"
        m = ITEM.match(l)
        if m:
            n = m.group(1)
            cands = [n] + [n[k:] for k in (1, 2) if len(n) > k and n[k] != "0"]
            ok = next((c for c in cands if key(c) > prev and key(c)[0] <= prev[0] + 4), None)
        if not m or ok is None:
            if out:
                out[-1]["lines"].append(l)
            continue
        prev = key(ok)
        out.append({"num": ok, "lines": [m.group(2)]})
    for it in out:
        raw = "\n".join(it.pop("lines"))
        flat = re.sub(r"\s+", " ", MARK_RE.sub("", raw)).strip()
        it["omitted"] = not flat or bool(re.fullmatch(r"[*\s\].\d]*", flat)) or flat.startswith(("[Omitted", "Omitted"))
        it["heading"] = ""
        words = raw
        if headed and (h := re.match(r"^\s*(?:\d{0,2}\[)?\s*([A-Z][^—]{2,250}?)\.?\]?\s*[—–]", MARK_RE.sub("", raw))):
            it["heading"] = re.sub(r"\s+", " ", h.group(1)).strip()
            words = MARK_RE.sub("", raw)[h.end():]
        it["text"] = flat
        it["subs"] = [] if it["omitted"] else parse_section("", "", words)
    return out


MARK_RE = re.compile(r"\d{0,2}\*+[ \t]*|\d{0,2}\[|\]")


def forms(lines):
    """The Third Schedule's forms of oath, headed by a Roman numeral alone on its line ("I", "2[III") and, where a
    form was split in two, by "A" and "B" under it: keys "I", "IIIA", "IIIB", …"""
    out, roman = [], None
    for l in lines:
        st = MARK_RE.sub("", l).strip()
        if re.fullmatch(r"I{1,3}|IV|VI{0,3}|IX|X", st):
            roman = st
            out.append({"num": st, "lines": []})
            continue
        if roman and re.fullmatch(r"[AB]", st):
            if out and out[-1]["num"] == roman and not "".join(out[-1]["lines"]).strip():
                out.pop()                       # "III" with no words of its own: only its A and B
            out.append({"num": roman + st, "lines": []})
            continue
        if out:
            out[-1]["lines"].append(l)
    for it in out:
        it["text"] = re.sub(r"\s+", " ", MARK_RE.sub("", "\n".join(it.pop("lines")))).strip()
        it["omitted"], it["heading"], it["subs"] = False, "", []
    return out


schedules = []
for k, (i, n) in enumerate(starts):
    j = starts[k + 1][0] if k + 1 < len(starts) else len(slines)
    block = slines[i + 1:j]
    head = " ".join(l.strip() for l in block[:3])
    arts_ = re.search(r"[\[(]\s*Articles?\s+([^\])]+)[\])]", head)
    sch = {"num": n, "name": f"{ORD[n - 1].title()} Schedule", "articles": arts_.group(1) if arts_ else "",
           "lists": {}, "items": []}
    if n == 7:
        idx = [(bi, m.group(1)) for bi, l in enumerate(block) if (m := re.match(r"^\s*List (I{1,3})\s*[—–-]", l))]
        for q, (bi, name) in enumerate(idx):
            bj = idx[q + 1][0] if q + 1 < len(idx) else len(block)
            sch["lists"][name] = items(block[bi + 1:bj])
    elif n == 3:
        sch["items"] = forms(block)
    else:
        sch["items"] = items(block, headed=n in (5, 6, 10))
    schedules.append(sch)


# --- the First Schedule's tables (States; Union territories) and the Fourth Schedule's seats -----------------------
def unmark(l):
    """Footnote markers out, columns kept: "5[6[9.]  Karnataka]" -> "    9.   Karnataka "."""
    l = re.sub(r"\d*\[", lambda m: " " * len(m.group(0)), l)
    return l.replace("]", " ")


def segments(l):
    return [(m.start(), m.group(0)) for m in re.finditer(r"\S+(?: \S+)*", l)]


def first_table(lines):
    """Rows of a two-column table "Name | Territories": the number and name at the left, the text at the right."""
    rows, cur, pending = [], None, None
    for raw in lines:
        if re.match(r"^\s*(Name\s+(Territories|Extent)|II\. THE UNION TERRITORIES|I\. THE STATES)\s*$", raw):
            continue
        l = unmark(raw)
        if re.fullmatch(r"[\s*.]*", l) and "*" in l:
            rows.append({"num": None, "omitted": True, "name": "", "text": ""})   # "[*   *   *]": an entry omitted
            cur = None
            continue
        segs = [(c, t) for c, t in segments(l) if not re.fullmatch(r"\d{1,2}", t)]       # lone markers
        if not segs:
            continue
        # "1      The territories which ..." above "[14.] West": the text of the row that starts on the next line
        if cur and not pending and segs[0][0] >= 18 and re.match(r"\[?The territor", " ".join(t for _, t in segs)) and cur["text"] and \
                re.search(r"[.\]]\s*$", cur["text"][-1]):
            pending = segs
            continue
        c0, t0 = segs[0]
        m = re.match(r"^(\d{1,2})\.\s*(.*)$", t0) if c0 < 16 else None
        if m:
            cur = {"num": m.group(1), "omitted": False, "name": [], "text": [], "tcol": 99}
            rows.append(cur)
            segs = ([(c0 + m.start(2), m.group(2))] if m.group(2) else []) + segs[1:]
            if pending:
                cur["text"] += [t for _, t in pending]
                cur["tcol"] = pending[0][0]
                pending = None
        if cur is None:
            continue
        for c, t in segs:
            if c < min(20, cur["tcol"] - 2) and len(t.split()) <= 3 and not re.match(r"\[?The territor", t):
                cur["name"].append(t)
            elif c < 20 and not cur["text"] and (k := re.search(r"\s\[?The territor", t)):   # "Punjab The territories"
                cur["name"].append(t[:k.start()])
                cur["text"].append(t[k.start():].strip())
                cur["tcol"] = c + k.start() + 1
            else:
                cur["text"].append(t)
                cur["tcol"] = min(cur["tcol"], c)
    for r in rows:
        if not r["omitted"]:
            r["name"] = re.sub(r"\s+", " ", " ".join(r["name"])).strip()
            r["text"] = re.sub(r"\s+", " ", " ".join(r["text"])).replace("- ", "-").strip()
        r.pop("tcol", None)
    return rows


def seat_table(lines):
    rows, total = [], None
    for raw in lines:
        l = unmark(raw)
        if (m := re.match(r"^\s*(\d{1,2})\.?\s+([A-Z][A-Za-z ]+?)\s*\.{3,}\s*(\d{1,3})\s*$", l)):
            rows.append({"num": m.group(1), "name": m.group(2).strip(), "seats": int(m.group(3))})
        elif re.match(r"^\s*\*[\s*.]*\*\s*$", l):
            rows.append({"num": None, "name": "", "seats": None})                  # an entry omitted
        elif (m := re.match(r"^\s*Total\s+(\d{1,4})\s*$", l)):
            total = int(m.group(1))
    return rows, total


S1 = next(i for i, n in starts if n == 1), next(i for i, n in starts if n == 2)
blk = slines[S1[0] + 1:S1[1]]
ut_at = next(i for i, l in enumerate(blk) if re.match(r"^\s*II\. THE UNION TERRITORIES\s*$", l))
st_at = next(i for i, l in enumerate(blk) if re.match(r"^\s*I\. THE STATES\s*$", l))
S4 = next(i for i, n in starts if n == 4), next(i for i, n in starts if n == 5)
seats, seat_total = seat_table(slines[S4[0] + 1:S4[1]])
doc["first_schedule"] = {"states": first_table(blk[st_at + 1:ut_at]), "union_territories": first_table(blk[ut_at + 1:])}
doc["fourth_schedule"] = {"seats": seats, "printed_total": seat_total}
print(f"First Schedule: {sum(1 for r in doc['first_schedule']['states'] if not r['omitted'])} States, "
      f"{sum(1 for r in doc['first_schedule']['union_territories'] if not r['omitted'])} Union territories; "
      f"Fourth Schedule: {sum(1 for r in seats if r['num'])} rows, total printed {seat_total}")
# the Fourth Schedule is its table: one item, entry by entry ("1. Andhra Pradesh 11 … Total 233"), as the Acts that
# change it speak of entries, figures and the Total
schedules[3]["items"] = [{"num": "TABLE", "omitted": False, "heading": "", "subs": [],
                          "text": " ".join(f"{r['num']}. {r['name']} {r['seats']}" for r in seats if r["num"])
                          + f" Total {seat_total}"}]
# the First Schedule is its two tables: one item per entry in force, keyed by Part and today's number ("I_4", "II_6"),
# the text "4. Gujarat The territories ..." with the number, as the Acts renumber, insert and rename entries
schedules[0]["items"] = [{"num": f"{p}_{r['num']}", "omitted": False, "heading": "", "subs": [],
                          "text": f"{r['num']}. {r['name']} {r['text']}"}
                         for p, part in (("I", "states"), ("II", "union_territories"))
                         for r in doc["first_schedule"][part] if not r["omitted"]]
doc["schedules"] = schedules
json.dump(doc, open(sys.argv[2], "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print("schedules: " + ", ".join(
    f"{s['num']}: " + ("/".join(f"List {k} {len(v)} ({sum(x['omitted'] for x in v)} omitted)" for k, v in s["lists"].items())
                      if s["lists"] else f"{len(s['items'])} items") for s in schedules))
