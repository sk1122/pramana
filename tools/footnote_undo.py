"""The 1950 text of articles, worked back from today's print by its own footnotes; kept only where a 1949 witness agrees.

    python3 tools/footnote_undo.py sources/constitution/coi.txt build/constitution.json build/history-back.json \
        build/constitution1949-ws.json build/constitution1949-merged.json build/constitution1949b.json

The official print marks every amended span: "2[or co-operative societies]" with footnote 2 on that page, "Ins. by the
Constitution (Ninety-seventh Amendment) Act, 2011, s. 2 (w.e.f. 8-2-2012)." Footnote numbers restart on each page, so
each marker of build/constitution.json is matched to its page's note by aligning the marker sequence with the page text
of the print (sources/constitution/coi.txt).

For an article that tools/amend_undo.py could not take back to 1950 (an Act it does not read, or words an Act removed
without quoting them, or a 1950 text no scan agrees with), the markers are undone latest first:

  Ins. / Added / ins. by           the marked words go
  Subs. … for "X"  /  "X" omitted  the marked words become X ("further subs." chains are undone link by link)
  Subs. … for cl. (2) / omitted    the marked span becomes what the 1949 transcription has between the words around it

The result is accepted only if the 1949 text agrees with it: Wikisource's proofread transcription of the original word
for word (case, spacing and punctuation aside), or failing that both scans of the Government print with no difference
longer than a misread word. Accepted articles are written back into history-back.json with their steps (each with its
footnote's date); gen_replay_lean.py proves them like the rest. Nothing else is changed.
"""
import collections, difflib, json, re, sys

coi_p, con_p, hb_p, ws_p, s1_p, s2_p = sys.argv[1:7]
_src = open(__file__.replace("footnote_undo.py", "amend_apply.py")).read()
_ns = {"re": re, "json": json}
exec(_src[_src.index("def canon"):_src.index("# ------")], _ns)
canon, strip_markers = _ns["canon"], _ns["strip_markers"]

# --- the notes of each page, in marker order --------------------------------------------------------------------
seq = []
last_act = None
for p in open(coi_p).read().split("\f"):
    L = p.split("\n")
    starts = [i for i, l in enumerate(L) if re.match(r"^1\.\s+\S", l)]
    notes = {}
    body = p
    if starts:
        k = starts[-1]
        body = "\n".join(L[:k])
        cur = None
        for l in L[k:]:
            m = re.match(r"^(\d+)\.\s+(.*)", l)
            if m and (cur is None or int(m.group(1)) == cur + 1):
                cur = int(m.group(1))
                notes[cur] = m.group(2)
            elif cur is not None and l.strip() and not re.search(r"THE CONSTITUTION OF INDIA", l):
                notes[cur] += " " + l.strip()
    for m in re.finditer(r"(\d+)\s*(\[|\*)", body):
        n = int(m.group(1))
        if n in notes:
            seq.append((n, re.sub(r"\s+", " ", notes[n]).strip()))

# Parts inserted whole ("1[PART IXA" with "Part IXA ins. by the Constitution (Seventy-fourth Amendment) Act, 1992, s. 2
# (w.e.f. 1-6-1993)."): their articles carry no marker of their own
PART_INS = {}
last_part = None
for p in open(coi_p).read().split("\f"):
    for _pm in re.finditer(r"^\s*\[?\s*PART\s+([IVXL]+[A-Z]*)\s*$", p, re.M):
        last_part = _pm.group(1)
    for m in re.finditer(r"(\d+)\s*\[\s*(PART|CHAPTER)\s+([IVXL]+[A-Z]*)\b", p):
        L = p.split("\n")
        k = [i for i, l in enumerate(L) if re.match(r"^1\.\s+\S", l)]
        if not k:
            continue
        notes = re.sub(r"\s+", " ", " ".join(L[k[-1]:]))
        n = re.search(r"(?:^| )" + m.group(1) + r"\. (.*?)(?= \d+\. [A-Z]|$)", notes)
        x = n and re.search(r"(?i:ins\.) by the Constitution \(([\w -]+?) Amendment\) Act, \d{4}, s\. (\d+).*?w\.\s?e\.\s?f\.\s*"
                             r"(\d{1,2})-(\d{1,2})-(\d{4})", n.group(1))
        if x:
            # a Chapter: the Part is the last PART heading before it on the pages read so far
            key = m.group(3) if m.group(2) == "PART" else (last_part, m.group(3))
            PART_INS[key] = (x.group(1), int(x.group(2)), int(x.group(5)) * 10000 + int(x.group(4)) * 100 + int(x.group(3)))

C = json.load(open(con_p))
marks = []          # (article, index of marker in the article, number)
for s in C["sections"]:
    if s.get("omitted"):
        continue
    for k, m in enumerate(re.finditer(r"(\d+)(\[|\*)", s["text"])):
        marks.append((s["num"], k, int(m.group(1))))
sm = difflib.SequenceMatcher(None, [x[0] for x in seq], [x[2] for x in marks], autojunk=False)
note_of = {}
for bl in sm.get_matching_blocks():
    for j in range(bl.size):
        a, k, _ = marks[bl.b + j]
        note_of[(a, k)] = bl.a + j

# --- reading a note ---------------------------------------------------------------------------------------------
TENS = {"twenty": 20, "thirty": 30, "forty": 40, "fifty": 50, "sixty": 60, "seventy": 70, "eighty": 80, "ninety": 90}
ORD = {w: i + 1 for i, w in enumerate("first second third fourth fifth sixth seventh eighth ninth tenth eleventh twelfth "
                                      "thirteenth fourteenth fifteenth sixteenth seventeenth eighteenth nineteenth".split())}
ORD.update({"twentieth": 20, "thirtieth": 30, "fortieth": 40, "fiftieth": 50, "sixtieth": 60, "seventieth": 70,
            "eightieth": 80, "ninetieth": 90, "hundredth": 100})


def ordinal(w):
    w = w.lower().replace("-", " ").replace("one hundred and ", "hundred ").replace("one hundredth", "hundredth").split()
    n = 0
    if w and w[0] == "hundred":
        n, w = 100, w[1:]
    if len(w) == 2 and w[0] in TENS and w[1] in ORD:
        return n + TENS[w[0]] + ORD[w[1]]
    if len(w) == 1 and w[0] in ORD:
        return n + ORD[w[0]]
    return None


AMD = re.compile(r"Constitution \(\s*([\w -]+?) Amendment\) Act, \d{4}", re.I)
ACT = re.compile(r"\b(?:the )?[A-Z][\w ,()&.'-]{2,120}?(?:Act|Order), \d{4}")
QUOTE = r"[“\"]([^”\"]+)[”\"]"


def link(t, ctx):
    """One change of a note: (act, sec, date, old) where old is the quoted words, "" for an insertion, None unknown."""
    m = AMD.search(t) or ACT.search(t)
    if m:
        ctx["act"] = (ordinal(m.group(1)) or 0) if m.re is AMD else 0
    elif "ibid" not in t:
        return None
    else:
        # "s. 56, ibid." after a note naming two Acts ("… 42nd …, s. 56 … and further subs. by the 44th …, s. 43"):
        # the Act of the previous note whose section it names, not merely the last Act named
        s_ = re.search(r"\bs\.\s?(\d+)", t)
        hit = [a_ for a_, n_ in ctx.get("prev", []) if s_ and n_ == int(s_.group(1))]
        if len(set(hit)) == 1:
            ctx["act"] = hit[0]
    if ctx.get("act") is None:
        return None
    sec = re.search(r"\bs\.\s?(\d+)", t)
    d = re.search(r"w\.\s?e\.\s?f\.(?:\s*to\b)?\s*(\d{1,2})\s*-\s*(\d{1,2})\s*-\s*(\d{4})", t)
    if d:
        date = int(d.group(3)) * 10000 + int(d.group(2)) * 100 + int(d.group(1))
    elif "retrospective" in t and ACT_DATE.get(ctx["act"]):
        date = ACT_DATE[ctx["act"]]       # in force from the Act's own date, read back: dated by that date
    else:
        return None
    rl = re.search(r"^\s*(?:Cls?|Clause|Sub-clause|Sub-cl)\.?\s*(\([\w]+\))\s*(?:has been\s*)?re-?(?:lettered|numbered) as", t, re.I)
    if rl:
        old = rl.group(1)
    elif re.search(r"^\s*Art\.\s*\w+\s*re-?numbered as", t, re.I):
        old = ""
    elif re.search(r"^\s*(?:Ins|Added)\b|\bins\. by\b|\badded by\b", t):
        old = ""
    elif re.search(r"\b[Ss]ubs\.", t):
        q = re.search(r"\bfor\s+" + QUOTE, t)
        old = q.group(1) if q else None
    elif re.search(r"omitted by", t, re.I):
        q = re.search(QUOTE + r"[^“\"]{0,40}omitted by", t, re.I)
        old = q.group(1) if q else None
    else:
        return None
    return {"act": ctx["act"], "sec": int(sec.group(1)) if sec else 0, "date": date, "old": old}


def links(note, ctx):
    out = _links(note, ctx)
    # the Acts this note names, each with its section, read from its words whether or not the note was read: an
    # "ibid." in the next note is resolved against them
    named = []
    for p in re.split(r"\s+and\s+(?=(?:further|subsequently)\b)", note):
        m, sc = AMD.search(p), re.search(r"\bs\.\s?(\d+)", p)
        if m and sc and ordinal(m.group(1)):
            named.append((ordinal(m.group(1)), int(sc.group(1))))
    if named:
        ctx["prev"] = named
    return out


KEEP = "\x00keep"


def _links(note, ctx):
    """A note may chain: "Subs. by A for “x” and further subs. by B for “y”" — the later link first in the list."""
    if re.search(r"date\s+(?:not|to\s+be)\s+notifi", note) and re.search(r"This\s+amendment\s+was\s+omitted", note):
        # "Cls. (3) and (4) omitted by the 42nd …, s. 18 (date not notified). This amendment was omitted by the 44th":
        # never in force, so the words in force did not change; the marker's words stay as they are
        m = AMD.search(note)
        if m:
            ctx["act"] = ordinal(m.group(1))
        sc = re.search(r"\bs\.\s?(\d+)", note)
        return [{"act": ctx.get("act") or 0, "sec": int(sc.group(1)) if sc else 0, "date": 19790620, "old": KEEP}]
    parts = re.split(r"\s+and\s+(?=further\s+subs\.)", note)
    out = []
    carry = None
    for p in parts:
        if re.search(r"\(not enforced\)|never (?:been )?brought into force", p):
            # a change never in force: the next change replaced the words that stood before it
            q = re.search(r"\bfor\s+" + QUOTE, p)
            m = AMD.search(p)
            if m:
                ctx["act"] = ordinal(m.group(1))
            carry = q.group(1) if q else None
            if carry is None:
                return None
            continue
        r = link(p, ctx)
        if r is not None and carry is not None:
            r["old"], carry = carry, None
        if r is None:
            return None
        out.append(r)
    return out[::-1]


ACT_DATE = {}
_c = collections.defaultdict(collections.Counter)
_cx = {}
for _n, _t in seq:
    _m = AMD.search(_t)
    if _m:
        _cx["act"] = ordinal(_m.group(1))
    _d = re.search(r"w\.\s?e\.\s?f\.\s*(\d{1,2})-(\d{1,2})-(\d{4})", _t)
    if _d and _cx.get("act"):
        _c[_cx["act"]][int(_d.group(3)) * 10000 + int(_d.group(2)) * 100 + int(_d.group(1))] += 1
ACT_DATE = {k: v.most_common(1)[0][0] for k, v in _c.items()}
LINKS = []
_ctx = {}
for _n, _t in seq:
    LINKS.append(links(_t, _ctx))


# articles that sit inside an insertion opened before them (a Chapter or several articles inserted together): the
# bracket opens in an earlier section and closes in this one or later
OPEN_INS = {}
_secs = [x for x in C["sections"] if not x.get("omitted")]
_stack = []          # (section index, marker key) of brackets still open
for _i, _s in enumerate(_secs):
    _k = 0
    for _m in re.finditer(r"(\d+)(\[|\*)|\]", _s["text"]):
        if _m.group(0) == "]":
            if _stack:
                _oi, _key = _stack.pop()
                # closed in a later section: the sections after the opening one, up to this one, sat inside it
                if _oi < _i and _i - _oi <= 12:
                    _jn = note_of.get(_key)
                    _l = LINKS[_jn] if _jn is not None else None
                    if _l and _l[-1]["old"] == "":
                        for _x in _secs[_oi + 1:_i + 1]:
                            OPEN_INS.setdefault(_x["num"], _l[-1])
        else:
            if _m.group(2) == "[":
                _stack.append((_i, (_s["num"], _k)))
            _k += 1


# --- the witnesses ----------------------------------------------------------------------------------------------
def loose(t):
    return re.sub(r"[^a-z0-9]+", " ", t.replace("’", "'").lower()).strip()


def body_of(t):
    m = re.match(r"\d+[A-Z]*\.\s*(.{0,250}?)\.?—", t)
    return t[m.end():] if m else re.sub(r"^\d+[A-Z]*\.\s*", "", t)


WS = {a["num"]: a["text"] for a in json.load(open(ws_p))["articles"]}
S1 = {a["num"]: canon(a["text"]) for a in json.load(open(s1_p))["articles"]}
S2 = {a["num"]: canon(a["text"]) for a in json.load(open(s2_p))["articles"]}


OATH = re.compile(r"\b(?:swear in the name of god|solemnly affirm)\b")


def oath(b, w):
    """The oath's two forms stand one above the other in the original; today's print sets the second within the next
    line. Both texts must have the same forms, the same number of times; their place is not compared."""
    if sorted(OATH.findall(b)) == sorted(OATH.findall(w)):
        return re.sub(r"\s+", " ", OATH.sub(" ", b)).strip(), re.sub(r"\s+", " ", OATH.sub(" ", w)).strip()
    return b, w


def scan_backs(a, b, w):
    """Every small difference between our 1950 words b and the transcription w, confirmed by a scan: the scan has our
    words there, with 15 letters either side."""
    sc = [loose(body_of(x[a])) for x in (S1, S2) if a in x]
    if not sc:
        return False
    for o, i1, i2, j1, j2 in difflib.SequenceMatcher(None, b, w, autojunk=False).get_opcodes():
        if o == "equal":
            continue
        ctx = b[max(0, i1 - 15):i2 + 15]
        if not any(ctx in x for x in sc):
            return False
    return True


def witness(a, base):
    b = loose(body_of(base))
    if a in WS:
        w = loose(re.sub(r"^\d+[A-Z]*\.\s*", "", WS[a]))
        b, w = oath(b, w)
        if b == w:
            return "transcription"
        # the transcription runs on into the next heading ("… the said sub-clause. Right against Exploitation"):
        # extra words there are accepted only if the original has them as a heading (no full stop, few words)
        if w.startswith(b + " ") and len(w) - len(b) <= 70:
            tail = WS[a][len(WS[a]) - (len(w) - len(b)) - 10:]
            if not re.search(r"[.;:]\s*\w+[^.;:]*[.;:]", tail[12:]) and len(w[len(b):].split()) <= 9:
                return "transcription"
        if w.startswith(b + " ") and re.match(r"\s*(?:part [ivxl]+[a-z]?|chapter [ivxl]+)\b", w[len(b):]) and len(w) - len(b) <= 160:
            return "transcription"           # the next Part's or Chapter's heading
        # a transcription that differs by more than a letter or two is a real disagreement: no scan overrides it
        ops = difflib.SequenceMatcher(None, b, w, autojunk=False).get_opcodes()
        if any(o != "equal" and max(i2 - i1, j2 - j1) > 3 for o, i1, i2, j1, j2 in ops):
            return None
        # a letter or two apart: kept if a scan has our words at each such place
        if scan_backs(a, b, w):
            return "transcription and a scan"
    # where the transcription differs (or lacks the article), both scans with no difference longer than a misread word
    if a in S1 and a in S2:
        for sc in (S1[a], S2[a]):
            x = loose(body_of(sc))
            ops = difflib.SequenceMatcher(None, b, x, autojunk=False).get_opcodes()
            if any(o != "equal" and max(i2 - i1, j2 - j1) > 12 for o, i1, i2, j1, j2 in ops):
                return None
        return "both scans"
    return None


def fill(a, left, right):
    """What the 1949 text has between the words before and after a span: the transcription's words, or, where it
    lacks the article, the words both scans give alike."""
    if a in WS:
        return fill_from(WS[a], left, right)
    if a in S1 and a in S2:
        x, y = fill_from(S1[a], left, right), fill_from(S2[a], left, right)
        if x is not None and x == y:
            return x
    return None


def fill_from(w, left, right):
    w = re.sub(r"^\d+[A-Z]*\.\s*", "", w)
    toks = [(m.start(), m.end(), loose(m.group())) for m in re.finditer(r"\S+", w)]
    toks = [t for t in toks if t[2]]
    norm = [t[2] for t in toks]
    lw = loose(left).split()
    rw = loose(right).split()
    for k in (8, 6, 4, 3):
        L = lw[-k:] if len(lw) >= k else lw
        R = rw[:k] if len(rw) >= k else rw
        ls = [i for i in range(len(norm) - len(L) + 1) if norm[i:i + len(L)] == L] if L else [-1]
        if len(ls) != 1:
            continue
        i0 = ls[0] + len(L)
        rs = [i for i in range(i0, len(norm) - len(R) + 1) if norm[i:i + len(R)] == R] if R else [len(norm)]
        if not rs:
            continue
        j0 = rs[0]
        st = toks[i0][0] if i0 < len(toks) else len(w)
        en = toks[j0][0] if j0 < len(toks) else len(w)
        if not L:
            st = 0
        return canon(w[st:en])
    return None


# --- undoing ----------------------------------------------------------------------------------------------------
HB = json.load(open(hb_p))
SEC = {s["num"]: s for s in C["sections"] if not s.get("omitted")}
log = collections.Counter()
INNER = re.compile(r"(\d+)\[([^\[\]]*)\]|(\d+)(\*(?:\s*\*)+)")


def undo_article(a):
    t = SEC[a]["text"]
    # number every marker by its order in the text, as the alignment did
    k = 0
    def tag(m):
        nonlocal k
        k += 1
        return f"\x01{k - 1}\x02" + (m.group(2) if m.group(2) == "[" else m.group(1) + "*")
    tagged = re.sub(r"(\d+)(\[|\*)", tag, t)
    ctx = {}
    plan = {}
    for i in range(k):
        j = note_of.get((a, i))
        if j is None:
            return None, "a marker's footnote is not matched"
        ls = LINKS[j]
        if not ls:
            return None, "a footnote is not read: " + seq[j][1][:70]
        plan[i] = [dict(x) for x in ls]
    if canon(strip_markers(re.sub(r"\x01\d+\x02", "", tagged))) != canon(strip_markers(t)):
        return None, "markers"
    return undo_core(tagged, plan, lambda l, r: fill(a, l, r), canon(strip_markers(t)))


def undo_core(tagged, plan, fillfn, final, head=None, stars=False):
    """Undo the tagged markers (\x01i\x02[…] or \x01i\x02N* * *), latest change first; plan[i] is the list of links of
    marker i, latest first. Returns ((base, forward steps), None) or (None, why). With stars, an omission's footnote
    number ("1***") is not part of the words."""
    if stars:
        clean = lambda x: canon(re.sub(r"\d+(?=\*)", "", strip_markers(re.sub(r"\x01\d+\x02", "", x))))
    else:
        clean = lambda x: canon(strip_markers(re.sub(r"\x01\d+\x02", "", x)))
    steps = []
    cur = tagged
    INN = re.compile(r"\x01(\d+)\x02(?:\[([^\[\]\x01]*)\]|\d+(\*(?:\s*\*)+))")
    while True:
        ms = list(INN.finditer(cur))
        if not ms:
            break
        # among the innermost markers, the latest change first
        m = max(ms, key=lambda m: plan[int(m.group(1))][0]["date"])
        i = int(m.group(1))
        lk = plan[i].pop(0)
        old = lk["old"]
        if old == KEEP:          # a change never in force: the span keeps its words
            old = m.group(2) if m.group(2) is not None else ""
            if m.group(2) is None:
                return None, "an omission never in force"
        if old is None and plan[i]:
            # an unquoted change with an earlier change still to undo at the same place: the words in between are
            # in no witness (the 1949 text is older still)
            return None, "the replaced words are not quoted and the transcription does not place them"
        if old is None:
            left, right = clean(cur[:m.start()]), clean(cur[m.end():])
            old = fillfn(left, right)
            if old is None:
                return None, "the replaced words are not quoted and the transcription does not place them"
            log["filled from the transcription"] += 1
        if head and old and not clean(cur[:m.start()]) and not old.startswith(head):
            old = head + old      # the span began with the entry's number ("1[25. Education …]"): so did the old words
        if plan[i]:      # an earlier link of a chain: the span stays marked, holding the older words
            nxt = cur[:m.start()] + f"\x01{i}\x02[" + old + "]" + cur[m.end():]
        else:
            nxt = cur[:m.start()] + old + cur[m.end():]
        before, after = clean(nxt), clean(cur)
        p = 0
        while p < min(len(before), len(after)) and before[p] == after[p]:
            p += 1
        q = 0
        while q < min(len(before), len(after)) - p and before[-1 - q] == after[-1 - q]:
            q += 1
        if before == after:      # no change to the words in force (e.g. a change never brought into force)
            cur = nxt
            continue
        steps.append({"act": lk["act"], "sec": lk["sec"], "date": lk["date"], "op": "splice",
                      "pos": len(before[:p].encode()), "old": before[p:len(before) - q], "new": after[p:len(after) - q],
                      "how": "footnote"})
        cur = nxt
    base = clean(cur)
    steps.reverse()
    if any(steps[j]["date"] > steps[j + 1]["date"] for j in range(len(steps) - 1)):
        return None, "the changes do not undo in date order"
    # the steps were made latest first, so in reverse they apply in date order; check that they do
    x = base.encode()
    for s in steps:
        o = s["old"].encode()
        if x[s["pos"]:s["pos"] + len(o)] != o:
            return None, "steps do not replay"
        x = x[:s["pos"]] + s["new"].encode() + x[s["pos"] + len(o):]
    if x.decode() != final:
        return None, "steps do not replay"
    return (base, steps), None


import os
DBG = os.environ.get("DBG")
changed = created = 0
why = collections.Counter()
DUMP = {}
for a, r in HB["articles"].items():
    if a not in SEC or r.get("created"):
        continue
    if r["back_to"] == 0 and not r.get("diffs") and "scan" not in r:
        continue           # already exact to 1950 and agreeing with the scans
    res, err = undo_article(a)
    if err:
        why[err.split(":")[0]] += 1
        if DBG:
            print("ERR", a, err)
        continue
    base, steps = res
    if base == "" and steps and steps[0]["old"] == "" and steps[0]["pos"] == 0:
        # the whole article sits inside an insertion: it begins on that date, in the words the print marks
        st0 = dict(steps[0], op="create")
        st0.pop("pos"); st0.pop("old")
        HB["articles"][a] = {"back_to": st0["act"], "created": True, "steps": [st0] + steps[1:], "today": r["today"],
                             "via": "footnotes", "before": {k: v for k, v in r.items() if k in ("stopped", "diffs", "scan")}}
        created += 1
        continue
    part = SEC[a].get("part")
    old49 = WS.get(a) or S1.get(a) or S2.get(a)
    new_here = not old49 or difflib.SequenceMatcher(None, loose(body_of(base)), loose(body_of(old49)), autojunk=False).ratio() < 0.6
    ins = None
    if a in OPEN_INS:
        ins = (OPEN_INS[a]["act"], OPEN_INS[a]["sec"], OPEN_INS[a]["date"], "footnote (inserted with the articles before it)")
    elif part in PART_INS and ordinal(PART_INS[part][0]):
        ins = (ordinal(PART_INS[part][0]), PART_INS[part][1], PART_INS[part][2], "footnote (Part inserted)")
    elif (part, SEC[a].get("chapter")) in PART_INS:
        x = PART_INS[(part, SEC[a].get("chapter"))]
        ins = (ordinal(x[0]), x[1], x[2], "footnote (Chapter inserted)")
    if ins and new_here and ins[0]:
        act_i, sec, d, how = ins
        if all(st["date"] >= d for st in steps):
            st0 = {"act": act_i, "sec": sec, "date": d, "op": "create", "new": base, "how": how}
            HB["articles"][a] = {"back_to": st0["act"], "created": True, "steps": [st0] + steps, "today": r["today"],
                                 "via": "footnotes", "before": {k: v for k, v in r.items() if k in ("stopped", "diffs", "scan")}}
            created += 1
            continue
    w = witness(a, base)
    if not w:
        why["the 1949 text does not agree"] += 1
        if os.environ.get("DUMPBASE"):
            DUMP[a] = {"base": base, "steps": steps}
        if DBG:
            sm2 = difflib.SequenceMatcher(None, loose(body_of(base)), loose(re.sub(r"^\d+[A-Z]*\.\s*", "", WS.get(a, S1.get(a, "")))), autojunk=False)
            print(a, [(sm2.a[i1:i2][:80], sm2.b[j1:j2][:80]) for o, i1, i2, j1, j2 in sm2.get_opcodes() if o != "equal"][:3])
        continue
    if r["today"] != canon(strip_markers(SEC[a]["text"])):
        why["today's text differs"] += 1
        continue
    HB["articles"][a] = {"back_to": 0, "base": base, "steps": steps, "today": r["today"], "via": "footnotes",
                         "witness": w, "before": {k: v for k, v in r.items() if k in ("stopped", "diffs", "scan")}}
    changed += 1
# --- the Seventh Schedule --------------------------------------------------------------------------------------
# Each entry of the three Lists, from the print's pages (markers tied to their page's notes), undone like an article;
# its 1950 words must agree with the transcription's entry. Keys "S7_I_2A" (List I, entry 2A).
WS7 = json.load(open(ws_p)).get("sched7", {})
NOTE_TXT = []
pages7 = []
on = False
for p in open(coi_p).read().split("\f"):
    if re.search(r"^\s*SEVENTH SCHEDULE\s*$", p, re.M) and re.search(r"List I—Union List", p):
        on = True
    if not on:
        continue
    L = p.split("\n")
    starts = [i for i, l in enumerate(L) if re.match(r"^1\.\s+\S", l)]
    notes, body = {}, p
    if starts:
        k0 = starts[-1]
        body = "\n".join(L[:k0])
        cur = None
        for l in L[k0:]:
            m = re.match(r"^(\d+)\.\s+(.*)", l)
            if m and (cur is None or int(m.group(1)) == cur + 1):
                cur = int(m.group(1))
                notes[cur] = m.group(2)
            elif cur is not None and l.strip() and not re.search(r"THE CONSTITUTION OF INDIA", l):
                notes[cur] += " " + l.strip()
    def mark(m):
        n = int(m.group(1))
        if n not in notes:
            return m.group(0)
        NOTE_TXT.append(re.sub(r"\s+", " ", notes[n]).strip())
        return f"\x03{len(NOTE_TXT) - 1}\x04" + ("[" if m.group(2) == "[" else m.group(1) + m.group(2))
    body = re.sub(r"(\d+)\s*(\[|\*(?:\s*\*)+)", mark, body)
    body = "\n".join(l for l in body.split("\n") if not re.match(r"^\s*(?:\d+\s+)?THE CONSTITUTION OF INDIA(?:\s+\d+)?\s*$|"
                                                                 r"^\s*\(Seventh Schedule\)\s*$|^\s*\d{1,4}\s*$|^\s*\(Article 246\)\s*$|^\s*SEVENTH SCHEDULE\s*$", l))
    pages7.append(body)
    if re.search(r"^\s*EIGHTH SCHEDULE", p, re.M):
        break
t7 = "\n".join(pages7)
t7 = t7[:t7.find("EIGHTH SCHEDULE")] if "EIGHTH SCHEDULE" in t7 else t7
S7 = {}                 # key -> marked text "2A. Deployment …"
lst = None
for part in re.split(r"(List I{1,3}—(?:Union|State|Concurrent) List)", t7):
    h = re.match(r"List (I{1,3})—", part)
    if h:
        lst = h.group(1)
        continue
    if not lst:
        continue
    for m in re.finditer(r"(?ms)^\s*((?:\x03\d+\x04\[)?(\d+[A-Z]*)\.\s.*?)(?=^\s*(?:\x03\d+\x04\[)?\d+[A-Z]*\.\s|\Z)", part):
        S7.setdefault(f"S7_{lst}_{m.group(2)}", re.sub(r"\s+", " ", m.group(1)).strip())
# links for the Schedule's notes, "ibid." read on from the Schedule's own notes in order
L7 = []
_ctx7 = {}
for _t in NOTE_TXT:
    L7.append(links(_t, _ctx7))
TODAY7 = {}
for l, es in C["schedules"][6]["lists"].items():
    for e in es:
        if not e.get("omitted"):
            TODAY7[f"S7_{l}_{e['num']}"] = canon(e["num"] + ". " + e["text"])
s7 = collections.Counter()
for key, marked in S7.items():
    if key not in TODAY7:
        continue
    plan, k = {}, 0
    def tag7(m):
        global k
        k += 1
        return f"\x01{k - 1}\x02"
    idx = [int(x) for x in re.findall(r"\x03(\d+)\x04", marked)]
    tagged = re.sub(r"\x03\d+\x04", tag7, marked)
    bad = None
    for i, j in enumerate(idx):
        if not L7[j]:
            bad = "a footnote is not read"
            break
        plan[i] = [dict(x) for x in L7[j]]
    final = canon(strip_markers(re.sub(r"\x01\d+\x02", "", tagged)))
    if bad or loose(final) != loose(TODAY7[key]):
        s7[bad or "the print's page and today's text differ"] += 1
        HB.setdefault("unreplayed", {})[key] = bad or "the print's page and today's text differ"
        continue
    _, lname, num = key.split("_")
    old49 = WS7.get(lname, {}).get(num)
    fill7 = (lambda l_, r_: fill_from(old49, re.sub(r"^\d+[A-Z]*\.\s*", "", l_), r_)) if old49 else (lambda l_, r_: None)
    res, err = undo_core(tagged, plan, fill7, final, head=num + ". ")
    if err:
        s7[err] += 1
        HB.setdefault("unreplayed", {})[key] = err
        continue
    base, steps = res
    body7 = lambda x: re.sub(r"^\d+[A-Z]*\.\s*", "", x)
    if base == "" or not loose(body7(base)):
        if steps and steps[0]["old"] == "":
            st0 = dict(steps[0], op="create")
            st0.pop("pos"); st0.pop("old")
            HB["articles"][key] = {"back_to": st0["act"], "created": True, "steps": [st0] + steps[1:], "today": final,
                                   "via": "footnotes", "schedule": 7}
            s7["inserted later"] += 1
        continue
    if old49 is None or loose(body7(base)) != loose(old49):
        s7["the 1949 text does not agree"] += 1
        HB.setdefault("unreplayed", {})[key] = "the 1949 text does not agree"
        HB.setdefault("unreplayed_1949", {})[key] = {"derived": base, "transcription": old49}
        continue
    HB["articles"][key] = {"back_to": 0, "base": base, "steps": steps, "today": final, "via": "footnotes",
                           "witness": "transcription", "schedule": 7}
    s7["exact to 1950"] += 1
HB["counts"]["Seventh Schedule entries"] = dict(s7)

# --- Schedules inserted whole (Tenth, Eleventh, Twelfth): "1[TENTH SCHEDULE …" with the inserting Act's note; each
# paragraph begins on that date in the words the print marks, changed since by the markers inside it.
def schedule_pages(head, stop):
    """The print's pages from the heading `head` to `stop`, markers tagged \x03i\x04 with their notes in NOTE_X."""
    out, on, first = [], False, None
    for p in open(coi_p).read().split("\f"):
        hm = re.search(r"(\d+)?\s*\[?\s*" + head + r"\s*$", p, re.M)
        if not on and hm and re.search(r"^\s*\[?\s*" + head + r"\s*$", p, re.M):
            on = True
        if not on:
            continue
        L = p.split("\n")
        starts = [i for i, l in enumerate(L) if re.match(r"^\s{0,3}1\.\s+\S", l)]
        notes, body = {}, p
        if starts:
            k0 = starts[-1]
            body = "\n".join(L[:k0])
            cur = None
            for l in L[k0:]:
                m = re.match(r"^\s{0,3}(\d+)\.\s+(.*)", l)
                if m and (cur is None or int(m.group(1)) == cur + 1):
                    cur = int(m.group(1))
                    notes[cur] = m.group(2)
                elif cur is not None and l.strip() and not re.search(r"THE CONSTITUTION OF INDIA", l):
                    notes[cur] += " " + l.strip()
        if first is None:
            fm = re.search(r"(\d+)\s*\[\s*" + head, body)
            first = re.sub(r"\s+", " ", notes.get(int(fm.group(1)), "")) if fm else ""
            body = body[body.find(head):]
        def mark(m):
            n = int(m.group(1))
            if n not in notes:
                return m.group(0)
            NOTE_X.append(re.sub(r"\s+", " ", notes[n]).strip())
            return f"\x03{len(NOTE_X) - 1}\x04" + ("[" if m.group(2) == "[" else m.group(1) + m.group(2))
        # numbers set on the line above their brackets ("3 4" over " [, [Meghalaya"): attach them in order
        BL = body.split("\n")
        for i_ in range(len(BL) - 1):
            mm = re.match(r"^\s*(\d{1,2}(?:\s+\d{1,2})*)\s*$", BL[i_])
            if not mm:
                continue
            nums = mm.group(1).split()
            slots = list(re.finditer(r"(?<![\d\]])\s?(\[|\*(?:\s*\*)+)", BL[i_ + 1]))
            if not slots or len(slots) < len(nums) or not all(int(n) in notes for n in nums):
                continue
            ln, off = BL[i_ + 1], 0
            for n, sm in zip(nums, slots):
                k = sm.start(1) + off
                ln = ln[:k] + n + ln[k:]
                off += len(n)
            BL[i_], BL[i_ + 1] = "", ln
        body = "\n".join(BL)
        body = re.sub(r"(\d+)\s*(\[|\*(?:\s*\*)+)", mark, body)
        st = body.find(stop)
        out.append(body[:st] if st >= 0 else body)
        if st >= 0:
            break
    t = "\n".join(l for l in "\n".join(out).split("\n")
                  if not re.match(r"^\s*(?:\d+\s+)?THE CONSTITUTION OF INDIA(?:\s+\d+)?\s*$|^\s*\(\w+ Schedule\)\s*$|^\s*\d{1,4}\s*$", l))
    return t, first


NOTE_X = []
RANGES = {}
sx = collections.Counter()


def key_le(a, b):
    """Entry numbers in order: 257 < 257A < 258."""
    pa = re.match(r"(\d+)([A-Z]*)", a)
    pb = re.match(r"(\d+)([A-Z]*)", b)
    return (int(pa.group(1)), pa.group(2)) <= (int(pb.group(1)), pb.group(2))
for snum, head, stop in ((9, "NINTH SCHEDULE", "TENTH SCHEDULE"), (10, "TENTH SCHEDULE", "ELEVENTH SCHEDULE"),
                         (11, "ELEVENTH SCHEDULE", "TWELFTH SCHEDULE"), (12, "TWELFTH SCHEDULE", "APPENDIX")):
    n_before = len(NOTE_X)
    t, first = schedule_pages(head, stop)
    whole = links(first, {}) if first else None
    whole = whole[-1] if whole and whole[-1]["old"] == "" else None
    today_items = {it["num"]: canon(it["num"] + ". " + it["text"]) for it in C["schedules"][snum - 1]["items"] if not it.get("omitted")}
    RANGES[snum] = []
    _raw = open(coi_p).read()
    _a = [m.start() for m in re.finditer(r"(?m)^\s*\d*\s*\[?\s*" + head + r"\s*$", _raw)]
    _b = _raw.find(stop, _a[-1]) if _a else -1
    _region = re.sub(r"\s+", " ", _raw[_a[-1]:_b if _b > 0 else None]) if _a else ""
    _notes = re.findall(r"\b\d+\. ((?:\w+ Schedule \()?[Ee]ntr(?:y|ies) [^()]{0,60}?(?:\)\s*)?(?:ins\.|added) by .*?\(w\.\s?e\.\s?f\.[^)]*\)\.)", _region)
    for nt in _notes + NOTE_X[n_before:]:
        m = re.search(r"\b[Ee]ntr(?:y|ies)\s+(\d+[A-Z]*)(?:\s+(?:to|and)\s+(\d+[A-Z]*))?[^.]{0,40}?\b(?:ins\.|added)\s+by", nt)
        if m:
            l = links(nt, {})
            if l and l[-1]["old"] == "":
                RANGES[snum].append((m.group(1), m.group(2) or m.group(1), l[-1]))
    # walk the text once: for every entry, the insertions open around its start (a batch of entries in one bracket)
    starts = [(m.start(), m.group(1)) for m in re.finditer(r"(?m)^\s*(?:\x03\d+\x04\[)?(?=(\d+[A-Z]*)\.\s)", t)]
    opens, stack, pos_open = {}, [], {}
    toks = list(re.finditer(r"\x03(\d+)\x04\[|\]", t))
    ti = 0
    for k, (st_, num) in enumerate(starts):
        # the entry's own text, from its start to the next entry's
        en_ = starts[k + 1][0] if k + 1 < len(starts) else len(t)
        while ti < len(toks) and toks[ti].start() < st_:
            stack.append(int(toks[ti].group(1))) if toks[ti].group(0) != "]" else (stack.pop() if stack else None)
            ti += 1
        enclosing = list(stack)
        seg = t[st_:en_]
        # brackets that open in this entry and do not close in it, or close one opened before: not the entry's own
        depth, keep, own = 0, [], []
        for m in re.finditer(r"\x03(\d+)\x04\[|\]", seg):
            if m.group(0) == "]":
                if depth:
                    depth -= 1
                    keep.append(m.span())
            else:
                # does it close inside the entry?
                rest, d2, closed = seg[m.end():], 1, False
                for q in re.finditer(r"\x03\d+\x04\[|\]", rest):
                    d2 += -1 if q.group(0) == "]" else 1
                    if d2 == 0:
                        closed = True
                        break
                if closed:
                    depth += 1
                    keep.append(m.span())
                    own.append(int(m.group(1)))
                else:
                    enclosing.append(int(m.group(1)))
        out, last = [], 0
        for a_, b_ in keep:
            pass
        # rebuild the entry: keep its own markers, drop the stray brackets of batches
        ks = {a_ for a_, _ in keep}
        seg2 = ""
        for m in re.finditer(r"\x03\d+\x04\[|\]|[^\x03\]]+|\x03\d+\x04", seg):
            if m.group(0) in ("]",) or m.group(0).startswith("\x03"):
                if m.start() in ks:
                    seg2 += m.group(0)
            else:
                seg2 += m.group(0)
        opens[num] = (re.sub(r"\s+", " ", seg2).strip(), enclosing)
    for num, (marked, enclosing) in opens.items():
        key = f"S{snum}_{num}"
        if num not in today_items:
            continue
        ins = None
        # the notes name their ranges: "Entries 87 to 124 ins. by …", "Ninth Schedule (entries 1 to 13) added by …"
        for nt in RANGES.get(snum, []):
            lo, hi, l = nt
            if key_le(lo, num) and key_le(num, hi):
                ins = l
        for e in ([] if ins else reversed(enclosing)):          # else the innermost insertion around the entry
            l = links(NOTE_X[e], {})
            if l and l[-1]["old"] == "":
                ins = l[-1]
                break
        ins = ins or whole
        if not ins:
            sx["no insertion note encloses it"] += 1
            HB.setdefault("unreplayed", {})[key] = "no insertion note encloses it"
            continue
        plan, kk = {}, [0]
        def tagx(m):
            kk[0] += 1
            return f"\x01{kk[0] - 1}\x02"
        idx = [int(x) for x in re.findall(r"\x03(\d+)\x04", marked)]
        tagged = re.sub(r"\x03\d+\x04", tagx, marked)
        bad = None
        ctxx = {"act": ins["act"]}
        for i_, j_ in enumerate(idx):
            l = links(NOTE_X[j_], ctxx)
            if not l:
                bad = "a footnote is not read"
                break
            plan[i_] = [dict(x) for x in l]
        final = canon(strip_markers(re.sub(r"\x01\d+\x02", "", tagged)))
        if bad or loose(final) != loose(today_items[num]):
            sx[bad or "the print's page and today's text differ"] += 1
            HB.setdefault("unreplayed", {})[key] = bad or "the print's page and today's text differ"
            continue
        res, err = undo_core(tagged, plan, lambda a_, b_: None, final, head=num + ". ")
        if err:
            sx[err] += 1
            HB.setdefault("unreplayed", {})[key] = err
            continue
        base, steps = res
        if not loose(base) or any(st["date"] < ins["date"] for st in steps):
            sx["changes before the entry's insertion"] += 1
            HB.setdefault("unreplayed", {})[key] = "changes before the entry's insertion"
            continue
        st0 = {"act": ins["act"], "sec": ins["sec"], "date": ins["date"], "op": "create", "new": base,
               "how": "footnote (inserted with its Schedule or batch of entries)"}
        HB["articles"][key] = {"back_to": ins["act"], "created": True, "steps": [st0] + steps, "today": final,
                               "via": "footnotes", "schedule": snum}
        sx[f"Sch. {snum}"] += 1
    sx[f"Sch. {snum} in force"] = len(today_items)
HB["counts"]["Schedules inserted whole"] = dict(sx)
print("Ninth to Twelfth Schedules:", dict(sx))

print("Seventh Schedule:", len(S7), "entries read from the print,", len(TODAY7), "in force;", dict(s7))

# --- the Fifth and Sixth Schedules, paragraph by paragraph ("S5_4", "S6_20B"): the print's markers undone as for an
# article; a paragraph from 1950 is kept only if its 1950 words agree with the transcription's paragraph, one inserted
# later only if the note that inserted it is read.
def ws_schedule(head, stop):
    src = "sources/constitution1949/wikisource-calligraphed"
    ld = open("tools/load_1949_wikisource.py").read()
    g = {"re": re, "json": json, "os": os, "src": src}
    exec(ld[ld.index("def body(w):"):ld.index("text = ")], g)
    meta = json.load(open(os.path.join(src, "META.json")))
    text = "\n".join(g["body"](open(os.path.join(src, f"page-{int(n):03d}.wiki")).read()) for n in sorted(meta, key=int))
    a = text.find("'" + head + "'")
    b = text.find("'" + stop + "'", a)
    if a < 0 or b < 0:
        return {}
    paras, cur = {}, None
    for ln in text[a:b].split("\n"):
        m = re.match(r"\s*'?(\d+[A-Z]?)\.\s+(?=\S)", ln)
        if m and (cur is None or 0 < int(re.match(r"\d+", m.group(1)).group()) - int(re.match(r"\d+", cur).group()) <= 3):
            cur = m.group(1)
            paras[cur] = []
        if re.match(r"\s*(?:Part|PART) [A-D]\s*$", ln):
            cur = cur and cur + "\x00"        # a Part heading and its title close the paragraph
            continue
        if cur and not cur.endswith("\x00"):
            paras[cur].append(ln)
        elif cur:
            cur = cur.rstrip("\x00") if False else cur
    return {k: re.sub(r"\s+", " ", " ".join(v).replace("'", " ")).strip() for k, v in paras.items()}


s56 = collections.Counter()
for snum, head, stop in ((5, "FIFTH SCHEDULE", "SIXTH SCHEDULE"), (6, "SIXTH SCHEDULE", "SEVENTH SCHEDULE")):
    n0 = len(NOTE_X)
    t, _ = schedule_pages(head, stop)
    t = "\n".join(l for l in t.split("\n") if not re.match(r"^\s*PART [A-D]\s*$|^\s*\[Articles? [^\]]*\]\s*$", l))
    W = ws_schedule(head.title().replace("Schedule", "Schedule"), stop.title())
    today = {it["num"]: canon(it["num"] + ". " + it["text"]) for it in C["schedules"][snum - 1]["items"] if not it.get("omitted")}
    ctxs = {}
    LX = {}
    for j in range(n0, len(NOTE_X)):
        LX[j] = links(NOTE_X[j], ctxs)
    # Part headings and their titles (capitals only) are not part of a paragraph
    t = "\n".join(l for l in t.split("\n") if not (re.search(r"[A-Z]{3}", l) and not re.search(r"[a-z]", l)
                                                    and not re.search(r"\x03|\d+\.", l)))
    paras, cur = {}, None
    for ln in t.split("\n"):
        m = re.match(r"^\s*(?:\x03\d+\x04\[)?(\d+[A-Z]*)\.\s+(?:\x03\d+\x04\[)?[A-Z]", ln)
        if m:
            n_ = int(re.match(r"\d+", m.group(1)).group())
            c_ = int(re.match(r"\d+", cur).group()) if cur else 0
            if m.group(1) not in paras and 0 <= n_ - c_ <= 3:     # paragraphs run in order (a list's "2." is not one)
                cur = m.group(1)
                paras[cur] = []
        if cur:
            paras[cur].append(ln)
    paras = {k: re.sub(r"\s+", " ", " ".join(v)).strip() for k, v in paras.items()}
    for num, marked in paras.items():
        if num not in today:
            continue
        key = f"S{snum}_{num}"
        idx = [int(x) for x in re.findall(r"\x03(\d+)\x04", marked)]
        kk = [0]
        def tg(m):
            kk[0] += 1
            return f"\x01{kk[0] - 1}\x02"
        tagged = re.sub(r"\x03\d+\x04", tg, marked)
        plan, bad = {}, None
        for i_, j_ in enumerate(idx):
            if not LX.get(j_):
                bad = "a footnote is not read"
                break
            plan[i_] = [dict(x) for x in LX[j_]]
        final = canon(re.sub(r"\d+(?=\*)", "", strip_markers(re.sub(r"\x01\d+\x02", "", tagged))))
        if bad or loose(final) != loose(today[num]):
            s56[bad or "the print's page and today's text differ"] += 1
            HB.setdefault("unreplayed", {})[key] = bad or "the print's page and today's text differ"
            if DBG and os.environ.get("DBG56") and not bad:
                import difflib
                a_, b_ = loose(final).split(), loose(today[num]).split()
                for op in difflib.SequenceMatcher(None, a_, b_).get_opcodes():
                    if op[0] != "equal":
                        print(key, "DIFF", op[0], " ".join(a_[op[1]:op[2]])[:100], "|", " ".join(b_[op[3]:op[4]])[:100])
                        break
            continue
        old49 = W.get(num)
        fl = (lambda l_, r_: fill_from(old49, re.sub(r"^\d+[A-Z]*\.\s*", "", l_), r_)) if old49 else (lambda l_, r_: None)
        res, err = undo_core(tagged, plan, fl, final, head=num + ". ", stars=True)
        if err:
            s56[err] += 1
            HB.setdefault("unreplayed", {})[key] = err
            continue
        base, steps = res
        if not loose(re.sub(r"^\d+[A-Z]*\.\s*", "", base)):
            if steps and steps[0]["old"] == "":
                st0 = dict(steps[0], op="create")
                st0.pop("pos"); st0.pop("old")
                HB["articles"][key] = {"back_to": st0["act"], "created": True, "steps": [st0] + steps[1:], "today": final,
                                       "via": "footnotes", "schedule": snum}
                s56[f"Sch. {snum} inserted later"] += 1
            continue
        _nn = lambda x: re.sub(r"^(?:\d+[a-z]* )+", "", loose(x))
        if old49 is None or _nn(base) != _nn(old49):
            s56["the 1949 text does not agree"] += 1
            HB.setdefault("unreplayed", {})[key] = "the 1949 text does not agree"
            HB.setdefault("unreplayed_1949", {})[key] = {"derived": base, "transcription": old49}
            if DBG and os.environ.get("DBG56"):
                import difflib
                a_, b_ = loose(base).split(), loose(num + ". " + (old49 or "")).split()
                print(key, "1949DIFF", [(o[0], " ".join(a_[o[1]:o[2]])[:80], " ".join(b_[o[3]:o[4]])[:80]) for o in difflib.SequenceMatcher(None, a_, b_).get_opcodes() if o[0] != "equal"][:4])
            continue
        HB["articles"][key] = {"back_to": 0, "base": base, "steps": steps, "today": final, "via": "footnotes",
                               "witness": "transcription", "schedule": snum}
        s56[f"Sch. {snum} from 1950"] += 1
    s56[f"Sch. {snum} in force"] = len(today)
HB["counts"]["Fifth and Sixth Schedules"] = dict(s56)
print("Fifth and Sixth Schedules:", dict(s56))

# --- the Eighth Schedule (languages) as one provision "S8_1": replayed forwards, since the print's notes give only
# the last renumbering. 1950: the transcription's list. The 21st and 71st Amendments: their own instructions as read
# into build/amendments.json ("entries 12 to 14 shall be re-numbered as entries 13 to 15 …, the entry "12. Sindhi."
# shall be inserted"). The 92nd: the languages the print marks as inserted by it, the list kept in alphabetical order as
# the print sets it; the 96th: "Odia" for "Oriya" (its note quotes the old word). Kept only if the result is today's.
def s8():
    w = open("sources/constitution1949/wikisource-calligraphed/page-451.wiki").read()
    langs = re.findall(r"(?m)^#\s*([A-Z][a-z]+)\.", w)
    if len(langs) != 14:
        return None, "the 1949 list is not read"
    L = list(langs)
    fmt = lambda L: " ".join(f"{i + 1}. {x}." for i, x in enumerate(L))
    vers = [(None, fmt(L))]
    A = {a["act"]: a for a in json.load(open(os.path.join(os.path.dirname(con_p), "amendments.json")))["acts"]}
    def apply(L, texts):
        old = list(L)                       # "existing" entries are numbered as before the Act
        ins = []
        for t in texts:
            for m in re.finditer(r"the entry \W(\d+)\. ([A-Z][a-z]+)\.", t):
                ins.append((int(m.group(1)), m.group(2)))
        new = sorted(old + [x for _, x in ins])
        for n, x in ins:
            if new.index(x) + 1 != n:
                return None
        return new
    for act, date in ((21, 19670410), (71, 19920831)):
        L2 = apply(L, [c.get("text", "") for c in A[act]["changes"]])
        if L2 is None:
            return None, f"Act {act}'s numbers do not agree with the list"
        L = L2
        vers.append(((act, date), fmt(L)))
    today = [it["text"].rstrip(".") for it in C["schedules"][7]["items"]]
    added92 = {"Bodo", "Dogri", "Maithili", "Santhali"}
    raw = open(coi_p).read()
    seg = raw[raw.rfind("EIGHTH SCHEDULE"):raw.find("NINTH SCHEDULE", raw.rfind("EIGHTH SCHEDULE"))]
    def inside(lang):
        i = seg.find(" " + lang + ".")
        return i > 0 and seg[:i].count("[") > seg[:i].count("]")
    marked = {x for x in ("Bodo", "Dogri", "Maithili", "Santhali") if inside(x)}
    if not added92 <= marked or "Ninety-second Amendment" not in seg:
        return None, "the print does not mark the 92nd Amendment's languages"
    L92 = sorted(L + sorted(added92))
    if [x if x != "Odia" else "Oriya" for x in today] != L92:
        return None, "the 92nd Amendment's list is not today's"
    vers.append(((92, 20040107), fmt(L92)))
    if "Subs. by the Constitution (Ninety-sixth Amendment) Act, 2011, s. 2, for “Oriya” (w.e.f. 23-9-2011)" not in re.sub(r"\s+", " ", seg):
        return None, "the 96th Amendment's note is not read"
    vers.append(((96, 20110923), fmt(today)))
    steps = []
    for (_, a), (k, b) in zip(vers, vers[1:]):
        p = 0
        while p < min(len(a), len(b)) and a[p] == b[p]:
            p += 1
        q = 0
        while q < min(len(a), len(b)) - p and a[-1 - q] == b[-1 - q]:
            q += 1
        steps.append({"act": k[0], "sec": 2, "date": k[1], "op": "splice", "pos": len(a[:p].encode()),
                      "old": a[p:len(a) - q], "new": b[p:len(b) - q], "how": "Act's instruction / print's note"})
    return {"back_to": 0, "base": vers[0][1], "steps": steps, "today": fmt(today), "via": "footnotes",
            "witness": "transcription", "schedule": 8}, None


r8, e8 = s8()
if r8:
    HB["articles"]["S8_1"] = r8
print("Eighth Schedule:", "replayed" if r8 else e8)

HB["counts"]["exact to 1950 by the print's footnotes"] = changed
for k in ("history stops at an Act", "exact to 1950, differs from the 1949 print", "exact to 1950, no scan to compare"):
    HB["counts"][k] = sum(1 for r in HB["articles"].values() if r.get("via") != "footnotes" and (
        (k.startswith("history") and r.get("stopped") and not r.get("created")) or
        (k.endswith("print") and r.get("diffs") and r["back_to"] == 0) or (k.endswith("compare") and "scan" in r)))
HB["counts"]["inserted later, by the print's footnotes"] = created
json.dump(HB, open(hb_p, "w"), ensure_ascii=False, indent=1)
if os.environ.get("DUMPBASE"):
    json.dump(DUMP, open(os.environ["DUMPBASE"], "w"), ensure_ascii=False, indent=1)
print(changed, "articles taken back to 1950 and", created, "to their insertion by the print's footnotes;", dict(log), "not:", dict(why.most_common(8)))
if DBG:
    for a in os.environ.get("DBGA", "").split(","):
        if a:
            print(a, "part", SEC[a].get("part"), PART_INS.get(SEC[a].get("part")), "open", OPEN_INS.get(a),
                  "w", a in WS, a in S1, a in S2, "res", undo_article(a)[1])
if DBG and os.environ.get("DBGR"):
    for k, v in RANGES.items():
        print(k, [(a, b, l["act"], l["date"]) for a, b, l in v])
    print([n[:90] for n in NOTE_X if re.search(r"[Ee]ntr", n)][:20])
