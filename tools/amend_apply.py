"""Apply the amendments read by tools/amend_parse.py to the Constitution as enacted, one change at a time, and record
each as a splice (article, byte offset, old words, new words) for Lean to check.

    python3 tools/amend_apply.py build/constitution1949.json build/amendments.json build/constitution.json \
        build/history.json [data/amendments/overrides.json]

Input texts are put in one canonical form first (canon(): curly and straight quotes alike, the dash forms ".-",
".—", ".--" alike, spaces collapsed), so that a difference left at the end is one of words, not of typography.

For each change the place is found in the text *as it then stood*:
  clause (4)                    the unit labelled "(4)" at the top level of the article
  sub-clause (b) of clause (1)  "(b)" inside "(1)"
  the second proviso            the second "Provided" in the current place
  Explanation, the Table, entry 12, paragraph 3 …
A change that cannot be placed is recorded with the reason and skipped; later changes to the same article still run,
so one failure does not hide the rest. Every change that is placed becomes a Lean step and the kernel re-checks it.
"""
import json, re, sys, collections, copy

base_p, amend_p, today_p, out_p = sys.argv[1:5]
over_p = sys.argv[5] if len(sys.argv) > 5 else None


def canon(t):
    t = t.replace("“", '"').replace("”", '"').replace("‘", "'").replace("’", "'").replace("`", "'")
    t = re.sub(r"\s*(?:—|–|―|‒|-{2,3})\s*", "—", t)
    t = re.sub(r"([.:,;])\s*-(?=\s|[A-Z(\"'])", r"\1—", t)
    t = re.sub(r"\s+", " ", t)
    t = re.sub(r"\s+([,;:.)])", r"\1", t).replace("( ", "(")
    return t.strip()


def strip_markers(t):
    return re.sub(r"\]", "", re.sub(r"\d*\[", "", t))


# ---------------------------------------------------------------------------------------------------------------
base = json.load(open(base_p))
amend = json.load(open(amend_p))
today = json.load(open(today_p))
over = json.load(open(over_p)) if over_p else {}

state = {}           # article -> canonical text
order = []           # articles in order
for a in base["articles"]:
    state[a["num"]] = canon(a["text"])
    order.append(a["num"])

LBL_NUM = r"\((\d{1,2}[A-Z]?)\)"


def label_of(unit):
    m = re.search(r"\(([\w]+)\)", unit)
    return m.group(1) if m else None


def top_units(text, start, end, kind):
    """Spans of units of one level inside text[start:end]: kind 'num' for (1),(1A); 'alpha' for (a); 'roman' for (i).
    A label counts when it starts the text or follows a dash, colon, full stop, semicolon or 'and'/'or'."""
    pat = {"num": r"\(\d{1,2}[A-Z]{0,2}\)", "alpha": r"\([a-z]{1,2}\)", "roman": r"\((?:[ivxl]+)\)"}[kind]
    seg = text[start:end]
    hits = []
    for m in re.finditer(r"(?:(?<=^)|(?<=—)|(?<=: )|(?<=\. )|(?<=; )|(?<=;)|(?<=—\s)|(?<=and )|(?<=or )|(?<=, ))(" + pat + r")\s",
                         seg):
        hits.append((start + m.start(1), m.group(1)))
    spans = []
    for i, (p, l) in enumerate(hits):
        e = hits[i + 1][0] if i + 1 < len(hits) else end
        spans.append((l[1:-1], p, e))
    return spans


def find_unit(text, start, end, unit):
    """(start, end) of a named unit inside text[start:end], or None. "clauses (3A) and (3B)" gives the span from the
    first to the end of the last."""
    u = unit.strip()
    mm = re.match(r"(?:the\s+)?(clauses|sub-clauses|paragraphs|entries)\s+(\([\w]+\)(?:\s*(?:,|and|to)\s*\([\w]+\))+)(.*)$", u, re.I)
    if mm:
        kind = mm.group(1).lower()[:-1] if not mm.group(1).lower().endswith("ies") else "entry"
        labs = re.findall(r"\(([\w]+)\)", mm.group(2))
        a = find_unit(text, start, end, f"{kind} ({labs[0]}){mm.group(3)}")
        b = find_unit(text, start, end, f"{kind} ({labs[-1]}){mm.group(3)}")
        return (a[0], b[1]) if a and b else None
    u = re.sub(r"^the\s+", "", u, flags=re.I)
    u = re.sub(r"\s+as\s+so\s+(?:amended|re-?numbered|re-?lettered|inserted)\b.*$", "", u)
    m = re.match(r"(clause|sub-clause|paragraph|sub-paragraph|item|entry)\s*\(?([\w]+)\)?(?:\s+of\s+(.+))?$", u, re.I)
    if m:
        kind, lab, rest = m.group(1).lower(), m.group(2), m.group(3)
        if rest:
            outer = find_unit(text, start, end, rest)
            if not outer:
                return None
            start, end = outer
        if kind in ("clause", "paragraph") and re.fullmatch(r"\d+[A-Z]*", lab):
            k = "num"
        elif re.fullmatch(r"[ivxl]+", lab) and kind in ("sub-clause", "item"):
            k = "roman"
        elif re.fullmatch(r"[a-z]{1,2}", lab):
            k = "alpha"
        elif re.fullmatch(r"\d+[A-Z]*", lab):
            k = "num"
        else:
            k = "roman"
        for l, s, e in top_units(text, start, end, k):
            if l == lab:
                return (s, e)
        return None
    m = re.match(r"(first|second|third|fourth|last)?\s*provisos?(?:\s+(?:to|of)\s+(.+))?$", u, re.I)
    if m:
        if m.group(2):
            outer = find_unit(text, start, end, m.group(2))
            if not outer:
                return None
            start, end = outer
        ps = [x.start() for x in re.finditer(r"Provided\b", text[start:end])]
        if not ps:
            return None
        idx = {"first": 0, "second": 1, "third": 2, "fourth": 3, "last": -1, None: 0}[m.group(1) and m.group(1).lower()]
        if idx >= len(ps):
            return None
        s = start + ps[idx]
        nxt = [start + p for p in ps if start + p > s]
        exm = re.compile(r"Explanation\s*[IVX]*\s*\.?\s*—").search(text, s, end)
        ex = exm.start() if exm else -1
        e = min([x for x in nxt + ([ex] if ex >= 0 else []) if x > s] or [end])
        return (s, e)
    m = re.match(r"Explanation\s*([IVX]*)(?:\s+(?:to|of)\s+(.+))?$", u, re.I)
    if m:
        if m.group(2):
            outer = find_unit(text, start, end, m.group(2))
            if not outer:
                return None
            start, end = outer
        lab = "Explanation" + (" " + m.group(1) if m.group(1) else "")
        s = text.find(lab, start, end)
        if s < 0:
            return None
        nx = re.compile(r"Explanation\s*[IVX]*\s*\.?\s*—").search(text, s + len(lab), end)
        return (s, nx.start() if nx else end)
    m = re.match(r"(?:marginal\s+heading|heading)", u, re.I)
    if m:
        h = re.match(r"\d+[A-Z]*\.\s+(.+?)\.—", text)
        if h:
            return (h.start(1), h.end(1))
        return None
    if re.match(r"(?:the\s+)?long\s+line", u, re.I):
        return (start, end)
    m = re.match(r"opening\s+portion", u, re.I)
    if m:
        k = re.search(r"\((?:1|a|i)\)\s", text[start:end])
        return (start, start + k.start()) if k else None
    return None


Log = []
steps = []          # (article, act, sec, date, kind, pos, old, new) on canonical text, byte offsets


def bpos(text, i):
    return len(text[:i].encode())


def splice(art, i, j, new, ch, how):
    t = state[art]
    old = t[i:j]
    steps.append({"art": art, "act": ch["act"], "sec": ch["sec"], "op": "splice", "pos": bpos(t, i), "old": old,
                  "new": new, "how": how})
    state[art] = t[:i] + new + t[j:]


def create(art, text, ch):
    if art in state:
        return False
    state[art] = text
    steps.append({"art": art, "act": ch["act"], "sec": ch["sec"], "op": "create", "new": text})
    return True


def remove(art, ch):
    if art not in state:
        return False
    del state[art]
    steps.append({"art": art, "act": ch["act"], "sec": ch["sec"], "op": "remove"})
    return True


def split_articles(new):
    """'31A. Saving … 31B. Validation …' -> [('31A', text), ('31B', text)]"""
    new = canon(new)
    hs = list(re.finditer(r"(?:^|(?<=[.;:\"'] ))(\d{1,3}[A-Z]{0,3})\.\s+(?=[A-Z(])", new))
    out = []
    for i, m in enumerate(hs):
        e = hs[i + 1].start() if i + 1 < len(hs) else len(new)
        out.append((m.group(1), new[m.start():e].strip()))
    return out


def place(art, path):
    t = state[art]
    s, e = 0, len(t)
    for u in path:
        r = find_unit(t, s, e, u)
        if r is None:
            return None, u
        s, e = r
    return (s, e), None


def apply(ch):
    op = ch["op"]
    tg = ch.get("target") or {}
    if op in ("not-an-amendment",):
        return "skip"
    if op.startswith("insert-articles") or op in ("substitute-article", "substitute-articles"):
        arts = split_articles(ch.get("new") or "")
        if not arts:
            return "no new articles read"
        if op.startswith("substitute"):
            for a, txt in arts:
                if a in state:
                    t = state[a]
                    splice(a, 0, len(t), txt, ch, "article substituted")
                else:
                    create(a, txt, ch)
            return "ok"
        bad = [a for a, _ in arts if a in state]
        if bad:
            return f"article {bad[0]} already exists"
        for a, txt in arts:
            create(a, txt, ch)
        return "ok"
    if op == "omit-article":
        nums = re.findall(r"[\dA-Z]+", ch.get("anchor", ""))
        for a in nums:
            if not remove(a, ch):
                return f"article {a} not there"
        return "ok"
    if tg.get("kind") != "article":
        return "not an article (Schedules are applied separately)"
    art = tg["num"]
    if art not in state:
        return f"article {art} not there"
    path = list(tg.get("path", [])) + list(ch.get("path", []))
    span, miss = place(art, path)
    t = state[art]
    old, new = canon(ch.get("old") or ""), canon(ch.get("new") or "")
    if span is None:
        # The clause could not be found (often the OCR of 1949 lost its label). A word change still has one place if
        # its words occur exactly once in the whole article; Lean re-checks the splice either way.
        if op in ("substitute-words", "omit-words", "insert-words-after", "insert-words-before") and old \
                and not ch.get("every") and t.count(old) == 1:
            span = (0, len(t))
            ch = dict(ch, placed=f"{miss} not found; the words occur once in the article")
        else:
            return f"cannot find {miss}"
    s, e = span
    if op in ("substitute-words", "omit-words", "insert-words-after", "insert-words-before"):
        hits = [m.start() for m in re.finditer(re.escape(old), t[s:e])] if old else []
        if not hits:
            return f"words not found: {old[:60]}"
        targets = hits if ch.get("every") else hits[:1]
        for h in reversed(targets):
            i = s + h
            if op == "substitute-words":
                splice(art, i, i + len(old), new, ch, op)
            elif op == "omit-words":
                j = i + len(old)
                if i > 0 and state[art][i - 1] == " " and (j >= len(state[art]) or state[art][j] in " ,;.:"):
                    i -= 1
                splice(art, i, j, "", ch, op)
            elif op == "insert-words-after":
                j = i + len(old)
                sep = "" if new[:1] in ",;.:)" else " "
                splice(art, j, j, sep + new, ch, op)
            else:
                splice(art, i, i, new + " ", ch, op)
        return "ok"
    if op == "substitute-unit":
        r = find_unit(t, s, e, ch["unit"])
        if not r:
            return f"cannot find {ch['unit']}"
        i, j = r
        tail = t[i:j]
        keep = re.search(r"\s+$", tail)
        j2 = j - (len(keep.group(0)) if keep else 0)
        splice(art, i, j2, new, ch, op)
        return "ok"
    if op in ("insert-unit-after", "insert-unit-before"):
        r = find_unit(t, s, e, ch["unit"])
        if not r:
            return f"cannot find {ch['unit']}"
        i, j = r
        if op.endswith("after"):
            j2 = j
            while j2 > i and t[j2 - 1] == " ":
                j2 -= 1
            splice(art, j2, j2, " " + new, ch, op)
        else:
            splice(art, i, i, new + " ", ch, op)
        return "ok"
    if op == "omit-unit":
        r = find_unit(t, s, e, ch["unit"])
        if not r:
            return f"cannot find {ch['unit']}"
        i, j = r
        splice(art, i, j, "", ch, op)
        return "ok"
    if op == "add-at-end":
        j = e
        while j > s and t[j - 1] == " ":
            j -= 1
        splice(art, j, j, (" " if new[:1] not in ",;.:" else "") + new, ch, op)
        return "ok"
    return f"op {op} not applied"


DATES = {}  # act -> in force from (yyyymmdd); filled from data/amendments/dates.tsv if present
try:
    for ln in open("data/amendments/dates.tsv"):
        if ln.strip() and not ln.startswith("#"):
            a, d = ln.split("\t")[:2]
            DATES[int(a)] = int(d)
except FileNotFoundError:
    pass

results = collections.Counter()
for act in amend["acts"]:
    chs = over.get(str(act["act"]), act.get("changes", []))
    for ch in chs:
        if ch["op"] == "other":
            Log.append({"act": ch["act"], "sec": ch["sec"], "status": "not read", "text": ch.get("text", "")[:200]})
            results["not read"] += 1
            continue
        try:
            st = apply(ch)
        except Exception as ex:
            st = f"error {ex}"
        results["ok" if st == "ok" else ("skip" if st == "skip" else "failed")] += 1
        if st not in ("ok", "skip"):
            Log.append({"act": ch["act"], "sec": ch["sec"], "op": ch["op"], "status": st, "text": ch.get("text", "")[:200]})

# compare with today's print, article by article
tp = {s["num"]: canon(strip_markers(s["text"])) for s in today["sections"] if not s["omitted"]}
same = [a for a in tp if state.get(a) == tp[a]]
differ = [a for a in tp if a in state and state[a] != tp[a]]
missing = [a for a in tp if a not in state]
extra = [a for a in state if a not in tp]
json.dump({"results": results, "log": Log, "steps": steps, "state": state, "same": same, "differ": differ,
           "missing": missing, "extra": extra}, open(out_p, "w"), indent=1, ensure_ascii=False)
print(f"changes: {dict(results)}; articles same as today's print: {len(same)}, differ: {len(differ)}, "
      f"missing: {len(missing)}, extra: {len(extra)}")
