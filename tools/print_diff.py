"""Where today's print differs from the 1949 text as changed by every Amendment Act.

    python3 tools/print_diff.py build/history.json build/constitution.json build/print-diff.json [build/constitution1949b.json]

For each article the replayed text (1949 OCR + the Acts' changes, from tools/amend_apply.py) and today's print are
split into words and aligned (headings left out: in 1949 they were side notes). Each difference is one of:
  ocr       a word of the replay is a misreading of today's word (one or two letters off, or only case and
            punctuation differ, or a known confusion like "6" for "b"); the scan is at fault, not the print
  gap       the replay is missing or has extra words where an Act's change was not read or could not be applied
            (the article had an unread or failed change); the reading is at fault
  wording   anything else: the words really differ. Candidate print errors (or changes made by an instrument the
            replay does not hold, such as an Order); each is checked by a person against both scans and the Act.
With a second, independent OCR of another copy of the 1949 print, a wording difference in an article no Act touched is
kept only if both scans read the same words.
"""
import json, re, sys, difflib, collections

hist, today_p, out = sys.argv[1:4]
second = json.load(open(sys.argv[4])) if len(sys.argv) > 4 else None
H = json.load(open(hist))
today = {s["num"]: s for s in json.load(open(today_p))["sections"] if not s["omitted"]}
touched = collections.defaultdict(list)
for st in H.get("steps", []):
    touched[st["art"]].append(st["act"])
bad_arts = set()
# every article an Amendment Act names, whether or not its instruction was read
AM = json.load(open("build/amendments.json"))
for a in AM["acts"]:
    for c in a.get("changes", []):
        t = c.get("target") or {}
        if t.get("kind") == "article" and t.get("num"):
            if c["op"] in ("other",):
                bad_arts.add(t["num"])
            touched[t["num"]].append(a["act"])
        for m in re.finditer(r"\barticles?\s+(\d+[A-Z]*)", c.get("text", "")):
            touched[m.group(1)].append(a["act"])


def body(t):
    t = re.sub(r"\]", "", re.sub(r"\d*\[", "", t))
    t = re.sub(r"\d*\*{3,}", " ", t)
    m = re.match(r"\s*\d+[A-Z]*\.\s.{0,300}?\.\s*[—–-]{1,2}\s*", t)
    return t[m.end():] if m else t


def words(t):
    t = t.replace("“", '"').replace("”", '"').replace("‘", "'").replace("’", "'")
    return re.findall(r"[A-Za-z0-9]+(?:[-'][A-Za-z0-9]+)*", t)


def lev(a, b):
    if abs(len(a) - len(b)) > 2:
        return 9
    prev = list(range(len(b) + 1))
    for i, x in enumerate(a, 1):
        cur = [i]
        for j, y in enumerate(b, 1):
            cur.append(min(prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + (x != y)))
        prev = cur
    return prev[-1]


def ocr_like(a, b):
    a2, b2 = " ".join(a).lower(), " ".join(b).lower()
    if a2.replace(" ", "") == b2.replace(" ", ""):
        return True
    if len(a) == len(b) and all(lev(x.lower(), y.lower()) <= max(1, min(len(x), len(y)) // 4) for x, y in zip(a, b)):
        return True
    return lev(a2, b2) <= max(2, len(b2) // 5)


res = {"articles": {}, "counts": collections.Counter()}
sec = {a["num"]: a["text"] for a in second["articles"]} if second else {}
for num, s in today.items():
    st = H["state"].get(num)
    if st is None:
        continue
    A, B = words(body(st)), words(body(s["text"]))
    sm = difflib.SequenceMatcher(a=A, b=B, autojunk=False)
    diffs = []
    for op, i1, i2, j1, j2 in sm.get_opcodes():
        if op == "equal":
            continue
        a, b = A[i1:i2], B[j1:j2]
        heading = a and not b and all(re.fullmatch(r"[A-Z][A-Za-z]*|PART|[IVXL]+|of|and|the|to|in|Arts?|\d+", w)
                                          for w in a) and any(re.fullmatch(r"[A-Z]{3,}|Part|Arts?|[A-Z][a-z]+", w) for w in a)
        small = all(len(w) <= 2 for w in a + b)
        moved = (a and not b and " ".join(a) in " ".join(B[max(0, j1 - 12):j2 + 12])) or \
                (b and not a and " ".join(b) in " ".join(A[max(0, i1 - 12):i2 + 12]))
        if a and b and ocr_like(a, b) or heading or small or moved:
            kind = "ocr"
        elif num in bad_arts or (not a or not b) and len(a) + len(b) > 6:
            kind = "gap"
        else:
            kind = "wording"
        if kind == "wording" and second and not touched.get(num):
            W2 = words(body(sec.get(num, "")))
            ctx = " ".join(A[max(0, i1 - 3):i2 + 3])
            if ctx and ctx not in " ".join(W2):
                kind = "ocr"          # the other copy does not read these words: a misreading of one scan
        diffs.append({"kind": kind, "replay": " ".join(a), "print": " ".join(b),
                      "context": " ".join(B[max(0, j1 - 6):j2 + 6])})
    for d in diffs:
        res["counts"][d["kind"]] += 1
    res["articles"][num] = {"acts": sorted(set(touched.get(num, []))), "diffs": diffs,
                            "words": len(B), "exact": not diffs}
res["counts"]["articles"] = len(res["articles"])
res["counts"]["exact_or_ocr_only"] = sum(1 for a in res["articles"].values()
                                         if all(d["kind"] == "ocr" for d in a["diffs"]))
json.dump(res, open(out, "w"), indent=1, ensure_ascii=False)
print(dict(res["counts"]))
