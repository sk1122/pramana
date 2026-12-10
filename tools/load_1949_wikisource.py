"""The Constitution as adopted in 1949, from Wikisource's proofread transcription of the calligraphed original.

    python3 tools/load_1949_wikisource.py sources/constitution1949/wikisource-calligraphed build/constitution1949-ws.json

The pages (fetched with their revision ids in META.json; only pages marked Proofread or Validated) set the body in
the first block of an {{overfloat image}} and the side notes (headings) in the others; only the body is kept. Markup is
dropped ({{hi|…}}, {{left margin|…|…}}, ''italic'', <br>), pages are joined in order, and a line that begins
"N. " (N an article number) starts article N. Articles on pages nobody has proofread are missing, not guessed.

Used as a third witness to the 1949 text (tools/amend_undo.py): where the two scans of the Government print disagree,
words that this transcription reads like one of them are taken. Never alone.
"""
import json, os, re, sys

src, out = sys.argv[1], sys.argv[2]
meta = json.load(open(os.path.join(src, "META.json")))


def body(w):
    w = re.sub(r"<noinclude>.*?</noinclude>", "", w, flags=re.S)
    m = re.search(r"\|\s*item1\s*=", w)
    if m:
        # the first item runs to the next field of the template (its braces are not always balanced in the source)
        e = re.search(r"\n\s*\|\s*(?:x1|y1|item2)\s*=", w[m.end():])
        w = w[m.end():m.end() + e.start()] if e else w[m.end():]
    w = re.sub(r"\[\[File:[^\]]*\]\]", "", w)
    w = re.sub(r"\|\s*width\s*=\s*\d+px", "", w)
    w = re.sub(r"</?p>", "\n", w)
    w = re.sub(r"</?(?:u|span|small|big|i|b|sup|sub|div|center)\b[^>]*>", "", w)       # inline markup, not words
    w = w.replace("<br>", "\n").replace("<br />", "\n").replace("''", "")
    w = re.sub(r"\{\{sfrac\|([^{}|]*)\|([^{}|]*)\}\}", r"\1/\2", w)
    w = re.sub(r"\{\{sfracN\|([^{}|]*)\|([^{}|]*)\}\}", r"\1 \2", w)    # the oath's two forms, one above the other
    w = re.sub(r"\{\{(?:color)\|[^{}|]*\|([^{}]*)\}\}", r"\1", w)
    w = re.sub(r"\{\{anchor\|[^{}]*\}\}", "", w)
    for _ in range(6):
        w = re.sub(r"\{\{(?:gap|nop|dhr)[^{}]*\}\}", " ", w)
        w = re.sub(r"\{\{(?:left margin|hanging indent|block center|fine block|justify|hi|smaller|larger|x-larger|xx-larger|cursive|sc|center|c|x-smaller|right|li|bl|float left)\s*\|(?:\s*\d+(?:\.\d+)?em\s*\|)?([^{}]*)\}\}", r"\1", w, flags=re.I)
    w = re.sub(r"\{\{[^{}]*\}\}", "", w)
    # templates opened on one page and closed on the next leave their names and bars behind
    w = re.sub(r"\b(?:block center|fine block|justify|left margin|hi|overfloat image)\b\s*\|(?:\s*\d+(?:\.\d+)?em\s*\|)?", "\n", w)
    w = re.sub(r"\b(?:left margin|hanging indent)\s*\|?\s*\d+(?:\.\d+)?em\b", "\n", w, flags=re.I)
    return re.sub(r"[{}|]+", "\n", w)


text = "\n".join(body(open(os.path.join(src, f"page-{int(n):03d}.wiki")).read()) for n in sorted(meta, key=int))
arts, cur = {}, None
for ln in text.split("\n"):
    m = re.match(r"\s*(\d{1,3}[A-Z]?)\.\s*(?=[A-Z(\"“—])", ln)
    n = m and int(re.match(r"\d+", m.group(1)).group())
    # articles run in order: the next one is at most a few numbers on (a number further off is a figure in the text)
    if (cur == "395" and m) or re.match(r"\W*First Schedule\W*$", ln):
        break                                   # the Schedules follow
    if m and ((cur is None and n <= 5) or (cur is not None and 0 <= n - int(re.match(r"\d+", cur).group()) <= 30)):
        cur = m.group(1)
        arts.setdefault(cur, [])
    if cur:
        arts[cur].append(ln)
# the Seventh Schedule's three Lists: entries numbered "N." or by wiki list items ("# …", numbered in order)
sched7 = {}
i0 = text.find("List I—Union List")
i1 = text.find("Eighth Schedule", i0)
if i0 >= 0:
    lst, num = None, 0
    for ln in text[i0:i1 if i1 > 0 else None].split("\n"):
        h = re.search(r"List (I{1,3})—(?:Union|State|Concurrent) List", ln)
        if h and len(ln.strip()) < 40 + len(h.group(0)):
            lst, num = h.group(1), 0
            sched7[lst] = {}
            continue
        if lst is None or not ln.strip():
            continue
        st = re.search(r"<ol start\s*=?\s*\"?(\d+)", ln)
        if st:
            num = int(st.group(1)) - 1
            continue
        ln = re.sub(r"</li>|</ol>", "", ln)
        ln = re.sub(r"^\s*<li>", "# ", ln)
        m = re.match(r"\s*#\s*(.*)", ln)
        e = re.match(r"\s*(\d+[A-Z]?)\.\s+(.*)", ln)
        if m:
            num += 1
            sched7[lst][str(num)] = m.group(1).strip()
        elif e and int(re.match(r"\d+", e.group(1)).group()) in (num + 1, num):
            num = int(re.match(r"\d+", e.group(1)).group())
            sched7[lst][e.group(1)] = e.group(2).strip()
        elif num:
            k = list(sched7[lst])[-1]
            sched7[lst][k] += " " + ln.strip()
rows = [{"num": a, "text": re.sub(r"\s+", " ", " ".join(v)).strip()} for a, v in arts.items()]
json.dump({"source": "Wikisource, The Constitution of India (Original Calligraphed and Illuminated Version), proofread pages",
           "pages": meta, "articles": rows,
           "sched7": {l: {k: re.sub(r"\s+", " ", v).strip() for k, v in d.items()} for l, d in sched7.items()}}, open(out, "w"), ensure_ascii=False, indent=1)
print(len(rows), "articles and", {l: len(d) for l, d in sched7.items()}, "Seventh Schedule entries from", len(meta), "proofread pages")
