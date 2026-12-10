"""The Constitution's history, worked backwards from today's official text.

    python3 tools/amend_undo.py build/constitution.json build/amendments.json build/constitution1949-merged.json \
        build/constitution1949b.json build/history-back.json

tools/amend_apply.py starts from the OCR of the 1949 print and applies each Amendment Act. OCR is never exact, so that
replay can only match today's print "up to misreadings". This script goes the other way. It starts from today's
official text, which is exact, and undoes the Acts' changes from the last Act to the first:

  "for the words A, the words B shall be substituted"   B must stand there now; put A back
  "after the words A, the words B shall be inserted"    "A B" must stand; take B out
  a clause or article inserted                          the inserted text must stand word for word; take it out
  a word, clause or article omitted, or replaced whole  the old words are not in the Act: the article's history
                                                         stops here, and the dates before it are left unknown

Each undo is checked: the words the Act put in must be found exactly where the Act says (or, if the place cannot be
found, exactly once in the article). An article whose changes all undo gets an exact text for 26 January 1950, built
from today's print and the Acts alone. That text is then compared with both 1949 scans. A difference that is a
misreading in a scan is noise. A difference where both scans agree with each other and not with the derived text is
a place where today's print and the Acts do not add up: either the print is wrong or a change was missed. Those are
listed for a person to check.

Undone changes are written back as forward steps (position, old words, new words) so Lean can replay them from the
1950 text to today's and prove the result equals the official print.
"""
import collections, difflib, json, os, re, sys

today_p, amend_p, scan1_p, scan2_p, out_p = sys.argv[1:6]

# the text helpers of amend_apply.py, without running its replay
_src = open(__file__.replace("amend_undo.py", "amend_apply.py")).read()
_ns = {"re": re, "json": json}
exec(_src[_src.index("def canon"):_src.index("# ------")], _ns)
exec(_src[_src.index("LBL_NUM"):_src.index("Log = []")], _ns)
exec(_src[_src.index("def split_articles"):_src.index("def place")], _ns)
canon, strip_markers, find_unit, split_articles = _ns["canon"], _ns["strip_markers"], _ns["find_unit"], _ns["split_articles"]

today = json.load(open(today_p))
amend = json.load(open(amend_p))
state = {s["num"]: canon(strip_markers(s["text"])) for s in today["sections"] if not s["omitted"]}
TODAY = dict(state)
stopped = {}                       # article -> the change that could not be undone (its history before is unknown)
fwd = collections.defaultdict(list)   # article -> forward steps, built back to front
log = collections.Counter()
WORDS = ("substitute-words", "omit-words", "insert-words-after", "insert-words-before")


def bpos(t, i):
    return len(t[:i].encode())


def place(art, ch):
    t = state[art]
    s, e = 0, len(t)
    for u in list((ch.get("target") or {}).get("path", [])) + list(ch.get("path", [])):
        r = find_unit(t, s, e, u)
        if r is None:
            return None
        s, e = r
    return s, e


def stop(art, ch, why):
    if art not in stopped:
        stopped[art] = {"act": ch["act"], "sec": ch["sec"], "op": ch["op"], "why": why}
    log["stopped: " + why] += 1


def record(art, ch, i, old, new, how):
    """The forward step that the undo just reversed: on the earlier text, `old` stands at i and becomes `new`."""
    fwd[art].append({"act": ch["act"], "sec": ch["sec"], "op": "splice", "pos": bpos(state[art], i), "old": old,
                     "new": new, "how": how})


def find_once(t, s, e, w):
    hits = [m.start() for m in re.finditer(re.escape(w), t[s:e])]
    if len(hits) == 1:
        return s + hits[0]
    if not hits and (s, e) != (0, len(t)) and t.count(w) == 1:
        return t.index(w)
    return None


SCAN = {a["num"]: canon(a["text"]) for a in json.load(open(scan1_p))["articles"]}


def place_from_scan(art, t, s, e, old):
    """Where the omitted words stood: find them once in the 1949 scan, take the words just before (or after) them
    there, and find those words exactly once in the current text. Returns (position, "after"|"before") or None."""
    for sc in (SCAN.get(art, ""), SCAN2.get(art, ""), WS.get(art, "")):
        r = _place(sc, t, s, e, old)
        if r:
            return r
    return None


def _place(sc, t, s, e, old):
    k = sc.find(old)
    if k < 0 or sc.count(old) != 1:
        return None
    for n in (6, 5, 4, 3):
        left = " ".join(sc[:k].split()[-n:])
        if len(left) >= 12:
            hits = [m.end() for m in re.finditer(re.escape(left), t[s:e])]
            if len(hits) == 1:
                return s + hits[0], "after"
        right = " ".join(sc[k + len(old):].split()[:n])
        if len(right) >= 12:
            hits = [m.start() for m in re.finditer(re.escape(right), t[s:e])]
            if len(hits) == 1:
                return s + hits[0], "before"
    return None


def loose(t):
    """Case, punctuation and spacing aside: how an Act's own print and the consolidated print may differ in form."""
    return re.sub(r"[^a-z0-9]+", " ", t.lower()).strip()


def same_inserted(now, act_text):
    """The article as it stands is the one the Act inserted: the same words, allowing for the heading (a marginal
    note in the Act, so often missing from its text), case, punctuation and spacing. A different word stops it."""
    if now == act_text:
        return True
    m = re.match(r"(\d+[A-Z]*)\.\s*(.{0,200}?)\.?—", now)
    body = now[m.end():] if m else now
    a = re.sub(r"^\d+[A-Z]*\.?\s*", "", act_text)
    if m and loose(a).startswith(loose(m.group(2))):
        a = a[len(m.group(2)):]                 # the Act's text did carry the heading
    return loose(body) == loose(a)


SCAN2 = {a["num"]: canon(a["text"]) for a in json.load(open(scan2_p))["articles"]}
# a third witness, optional: Wikisource's proofread transcription of the calligraphed original (tools/load_1949_wikisource.py)
WS = {}
if len(sys.argv) > 6 and os.path.exists(sys.argv[6]):
    WS = {a["num"]: re.sub(r"\s*—\s*", "—", canon(a["text"])) for a in json.load(open(sys.argv[6]))["articles"]}


def dash(t):
    return re.sub(r"\s*—\s*", "—", t)
from_scan = collections.defaultdict(list)
ws_only = set()                                 # articles where only the transcription read the removed words
from_ws = set()                                 # articles where the transcription settled a disagreement of the scans       # article -> units whose removed words were read from the 1949 scans
CH = sorted(((a["act"], c) for a in amend["acts"] for c in a.get("changes", [])), key=lambda x: x[0])


def label(unit):
    m = re.search(r"\(([\w]+)\)\s*$", re.sub(r"\s+of\s+.*$", "", unit))
    return m and m.group(1)


def earlier_text(art, ch):
    """The unit as an earlier Act put it in, quoted in that Act: (text, the earlier change)."""
    lab = label(ch["unit"])
    best = None
    for act, c in CH:
        if act >= ch["act"] or (c.get("target") or {}).get("num") != art or not c.get("new"):
            continue
        if c["op"] in ("insert-unit-after", "insert-unit-before", "add-at-end", "substitute-unit"):
            m = re.match(r"\(([\w]+)\)", canon(c["new"]))
            if lab and m and m.group(1) == lab or (c["op"] == "substitute-unit" and c.get("unit") == ch["unit"]
                                                     and c.get("path") == ch.get("path")):
                best = (canon(c["new"]), c)
    return best


def scan_text(art, ch):
    """The unit as both 1949 scans read it, only if they read it the same."""
    out = []
    for sc in (SCAN, SCAN2, WS):
        t = sc.get(art)
        if not t:
            out.append(None)
            continue
        s, e = 0, len(t)
        for u in list((ch.get("target") or {}).get("path", [])) + list(ch.get("path", [])):
            r = find_unit(t, s, e, u)
            if r is None:
                break
            s, e = r
        else:
            r = find_unit(t, s, e, ch["unit"])
            out.append(t[r[0]:r[1]].strip() if r else None)
            continue
        out.append(None)
    # two of the three witnesses must read the unit alike (dashes spaced or not); the scans' own spelling is kept
    a, b, w = out
    if a and b and a == b:
        return a if len(a) > 3 else None
    for x in (a, b):
        if x and w and dash(x) == w and len(x) > 3:
            from_ws.add(art)
            return x
    # the scans disagree, or lost the unit: the proofread transcription alone, marked as such
    if w and len(w) > 3:
        ws_only.add(art)
        return w
    return None


def undo_unit(art, ch, t, s, e):
    """A clause (proviso, Explanation …) replaced or omitted whole: put back the old one, taken from the earlier Act
    that inserted it (exact) or, for 1950 words, from the 1949 scans where both read it alike (marked as such)."""
    src = earlier_text(art, ch)
    old = src[0] if src else scan_text(art, ch)
    if not old:
        return None
    if ch["op"] == "substitute-unit":
        r = find_unit(t, s, e, ch["unit"])
        if not r:
            return None
        i, j = r
        while j > i and t[j - 1] == " ":
            j -= 1
        if loose(t[i:j]) != loose(canon(ch.get("new") or "")):
            stop(art, ch, "the substituted clause does not match the text as it stood")
            return "stopped"
        cur = t[i:j]
        state[art] = t[:i] + old + t[j:]
        record(art, ch, i, old, cur, "substitute-unit")
    else:
        at = None
        if src and src[1]["op"] == "insert-unit-after" and src[1].get("unit"):
            r = find_unit(t, s, e, src[1]["unit"])
            if r:
                j = r[1]
                while j > r[0] and t[j - 1] == " ":
                    j -= 1
                at = (j, "after")
        if at is None and not src:
            at = place_from_scan(art, t, s, e, old)
        if at is None:
            return None
        i, side = at
        w = (" " + old) if side == "after" else (old + " ")
        state[art] = t[:i] + w + t[i:]
        record(art, ch, i, w, "", "omit-unit")
    if not src:
        from_scan[art].append(f"{ch['unit']} (Act {ch['act']})")
    return "ok"


def undo(ch):
    op, tg = ch["op"], ch.get("target") or {}
    if op in ("not-an-amendment", "act-without-text"):
        return "skip"
    if op.startswith("insert-articles"):
        arts = split_articles(ch.get("new") or "")
        if not arts:
            return "not read"
        for a, txt in arts:
            if a in stopped:
                continue
            if a not in state:
                return f"article {a} is not in the text"
            if not same_inserted(state[a], canon(txt)):
                stop(a, ch, "the inserted article does not match the text as it stood")
                continue
            fwd[a].append({"act": ch["act"], "sec": ch["sec"], "op": "create", "new": state[a]})
            del state[a]
            stopped[a] = {"act": ch["act"], "sec": ch["sec"], "op": "created", "why": "inserted by this Act"}
        return "ok"
    if tg.get("kind") != "article":
        return "not an article"
    art = tg["num"]
    if op in ("omit-article", "substitute-article", "substitute-articles"):
        for a in ([art] if op != "omit-article" else re.findall(r"[\dA-Z]+", ch.get("anchor", "")) or [art]):
            stop(a, ch, "the Act does not quote the words it removed")
        return "stopped"
    if art in stopped:
        return "already stopped"
    if art not in state:
        stop(art, ch, "article not in the text")
        return "stopped"
    if op == "other":
        stop(art, ch, "instruction not read")
        return "stopped"
    span = place(art, ch)
    t = state[art]
    s, e = span if span else (0, len(t))
    old, new = canon(ch.get("old") or ""), canon(ch.get("new") or "")
    if op == "substitute-words" and old and new and not ch.get("every"):
        i = find_once(t, s, e, new)
        if i is None:
            stop(art, ch, "the substituted words are not found once")
            return "stopped"
        state[art] = t[:i] + old + t[i + len(new):]
        record(art, ch, i, old, new, op)
        return "ok"
    if op == "insert-words-after" and old and new:
        sep = "" if new[:1] in ",;.:)" else " "
        i = find_once(t, s, e, old + sep + new)
        if i is None:
            stop(art, ch, "the inserted words are not found once after their anchor")
            return "stopped"
        j = i + len(old)
        state[art] = t[:j] + t[j + len(sep + new):]
        record(art, ch, j, "", sep + new, op)
        return "ok"
    if op in ("insert-unit-after", "insert-unit-before", "add-at-end") and new:
        w = (" " + new) if op != "insert-unit-before" else (new + " ")
        i = find_once(t, s, e, w)
        if i is None and op == "add-at-end" and t.endswith(new):
            i = len(t) - len(new) - (1 if t[:-len(new)].endswith(" ") else 0)
            w = t[i:]
        if i is None:
            stop(art, ch, "the inserted text is not found once")
            return "stopped"
        state[art] = t[:i] + t[i + len(w):]
        record(art, ch, i, "", w, op)
        return "ok"
    if op == "omit-words" and old and not ch.get("every"):
        at = place_from_scan(art, t, s, e, old)
        if at is None:
            stop(art, ch, "omitted words: their place is not clear from the 1949 scan")
            return "stopped"
        i, side = at
        w = (" " + old) if side == "after" else (old + " ")
        if old[:1] in ",;.:)" and side == "after":
            w = old
        state[art] = t[:i] + w + t[i:]
        record(art, ch, i, w, "", op + " (place read from the 1949 scan)")
        return "ok"
    if op in ("substitute-unit", "omit-unit") and ch.get("unit"):
        r = undo_unit(art, ch, t, s, e)
        if r:
            return r
    stop(art, ch, "the Act does not quote the words it removed" if op in ("omit-words", "omit-unit", "substitute-unit",
                                                                          "substitute-portion")
         else f"{op} not undone")
    return "stopped"


acts = sorted(amend["acts"], key=lambda a: a["act"])
for act in reversed(acts):
    for ch in reversed(act.get("changes", [])):
        try:
            st = undo(ch)
        except Exception as ex:          # a bad unit path: stop that article, never guess
            st = "error"
            if (ch.get("target") or {}).get("num"):
                stop(ch["target"]["num"], ch, f"error {ex}")
        log[st] += 1
for a in fwd:
    fwd[a].reverse()

# --- compare each article that undid all the way back with the two 1949 scans --------------------------------------
pd = {}
_pd = open(__file__.replace("amend_undo.py", "print_diff.py")).read()
pd.update({"re": re, "difflib": difflib, "collections": collections}); exec(_pd[_pd.index("def body"):_pd.index("res = {")], pd)
body, words, ocr_like = pd["body"], pd["words"], pd["ocr_like"]

HEAD = re.compile(r"(?:\w+ )?Pa\w{1,3} [IVXL1]+[A-Z]? [A-Za-z ]{3,70}? A\w{1,3} \w{1,4}(?: ?-\w{1,4})?(?: [A-Za-z]+){0,3}"
                  r"|[A-Z] B")         # a running head ("Part VI The States … Arts 157-159"), or the oath's "A.B."
scan1 = {a["num"]: a["text"] for a in json.load(open(scan1_p))["articles"]}
scan2 = {a["num"]: a["text"] for a in json.load(open(scan2_p))["articles"]}
out = {"articles": {}, "counts": collections.Counter(), "undo": dict(log)}
for a in TODAY:
    if a in stopped and stopped[a]["op"] != "created":
        out["articles"][a] = {"back_to": stopped[a]["act"], "stopped": stopped[a], "steps": fwd.get(a, []),
                              "today": TODAY[a]}
        out["counts"]["history stops at an Act"] += 1
        continue
    if a in stopped:          # added by an Act and undone back to its insertion: exact from that date
        out["articles"][a] = {"back_to": stopped[a]["act"], "created": True, "steps": fwd.get(a, []), "today": TODAY[a]}
        out["counts"]["exact from the Act that inserted it"] += 1
        continue
    base = state[a]
    rec = {"back_to": 0, "base": base, "steps": fwd.get(a, []), "today": TODAY[a]}
    if from_scan.get(a):
        rec["from_scan"] = from_scan[a]
    if a in from_ws:
        rec["witness_ws"] = True
    if a in ws_only:
        rec["ws_only"] = True
    if a not in scan1 and a in scan2:
        scan1[a], scan2[a] = scan2[a], ""          # the first scan's reading lost this article: use the second alone
    if a not in scan1:
        rec["scan"] = "not in the 1949 scan"
        out["counts"]["exact to 1950, no scan to compare"] += 1
        out["articles"][a] = rec
        continue
    A, B, C = words(body(base)), words(body(scan1[a])), words(body(scan2.get(a, "")))
    sm = difflib.SequenceMatcher(a=A, b=B, autojunk=False)
    diffs = []
    for op, i1, i2, j1, j2 in sm.get_opcodes():
        if op == "equal":
            continue
        x, y = A[i1:i2], B[j1:j2]
        if x and y and ocr_like(x, y) or all(len(w) <= 2 for w in x + y):
            continue
        if not x and HEAD.fullmatch(" ".join(y)):
            continue                     # a running head or side note the scan picked up at a page break
        ctx = " ".join(A[max(0, i1 - 3):i2 + 3])
        if ctx and C and ctx in " ".join(C):
            continue                     # the second scan reads the derived words: the first scan misread
        diffs.append({"derived": " ".join(x), "scan": " ".join(y), "context": " ".join(A[max(0, i1 - 6):i2 + 6])})
    rec["diffs"] = diffs
    k = "exact to 1950, agrees with the 1949 print" if not diffs else "exact to 1950, differs from the 1949 print"
    out["counts"][k] += 1
    out["articles"][a] = rec
json.dump(out, open(out_p, "w"), indent=1, ensure_ascii=False)
print(dict(out["counts"]), "; undo:", dict(log.most_common(8)))
