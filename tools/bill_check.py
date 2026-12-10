"""Check every amending Bill against the official text of the Act it amends.

    python3 tools/bill_check.py <bills dir> build/corpus-official build/bill-checks.json

<bills dir> holds bills.json and pdf/ from tools/sansad_bills.py. For each Bill whose title names an Act
("The X (Amendment) Bill, 2019" amends "The X Act, …") and whose text we have, the instructions it gives that quote
words are read:

    In section 5 of the principal Act, in sub-section (1), for the words "A", the words "B" shall be substituted.
    In section 7 …, the words "A" shall be omitted.
    In section 9 …, after the words "A", the words "B" shall be inserted.

and checked against India Code's text of that section today:

    pending Bill (not passed, not assented)   the words "A" must stand in the section, or the Bill cannot be
                                              applied as written ("old words missing")
    Bill that became an Act                   the words "B" must stand in the section, so India Code's consolidated
                                              text carries the change ("new words not in today's India Code text" means the published text
                                              lacks it, or a later Act changed the words again)

Only instructions with quoted words and one named section are read; the rest are counted as not read. Every
result names the Bill file and the India Code section, and tools/gen_bills_acts_lean.py proves each "stands" in Lean.
"""
import json, os, re, sys, glob, subprocess, collections, difflib

bills_dir, corpus_dir, out = sys.argv[1:4]
recs = json.load(open(os.path.join(bills_dir, "bills.json")))


def norm(t):
    t = t.replace("“", '"').replace("”", '"').replace("‘", "'").replace("’", "'").replace("—", "-").replace("–", "-")
    return re.sub(r"\s+", " ", t).strip()


# --- the Acts: title -> (id, sections) ---------------------------------------------------------------------------
acts = {}
for p in glob.glob(os.path.join(corpus_dir, "*.json")):
    a = json.load(open(p))
    key = re.sub(r"[^a-z0-9]+", " ", a["act"].lower()).strip()
    key = re.sub(r"^the ", "", key)
    # the heading is part of the section: Bills amend headings too ("for the heading, …")
    acts[key] = (a["id"], {str(s["num"]): norm((s.get("heading") or "") + " " + s["text"]) for s in a["sections"]})


def act_key(title):
    t = re.sub(r"[^a-z0-9]+", " ", title.lower()).strip()
    t = re.sub(r"^the ", "", t)
    return t


def find_act(name):
    k = act_key(name)
    if k in acts:
        return k
    m = difflib.get_close_matches(k, list(acts), n=1, cutoff=0.93)
    return m[0] if m else None


# --- reading a Bill -------------------------------------------------------------------------------------------------
Q = r"[\"“]([^\"”]{1,400}?)[\"”]"


sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pdfcol import main_column_text  # noqa: E402


def text_of(pdf):
    """The main column only: Bills print side headings ("Amendment of section 2.") and line numbers in the margins."""
    t = main_column_text(pdf)
    if len(re.findall(r"[A-Za-z]", t)) < 300:          # a layout the column cut does not fit: take everything
        t = subprocess.run(["pdftotext", "-layout", pdf, "-"], capture_output=True, text=True).stdout
    return t


def body_of(t):
    t = re.sub(r"(?m)^\s*\d{1,2}\s*$", "", t)                       # line numbers on their own line
    t = re.sub(r"(?m)\s{3,}\d{1,2}\s*$", "", t)                      # line numbers at the right margin
    t = re.sub(r"-\n\s*", "-", t)                                    # Bills are not hyphenated: a hyphen at a line end is
                                                                     # part of the word ("sub-section")
    m = re.search(r"B\s?E\s+it\s+enacted", t)
    if m:
        t = t[m.start():]
    m = re.search(r"STATEMENT OF OBJECTS AND REASONS|FINANCIAL MEMORANDUM|MEMORANDUM REGARDING DELEGATED", t)
    if m:
        t = t[:m.start()]
    return norm(t)


ACTNAME = r"[A-Z][^;:\"“”]{2,160}?(?:Act|Code|Ordinance|Regulation)\s*,?\s*\d{4}"


def principal(body, title=""):
    """The Act a Bill amends: the one it names "hereinafter referred to as the principal Act"; failing that, the
    Act its title names ("The Factories (Amendment) Bill, 2016" amends "the Factories Act")."""
    h = re.search(r"hereinafter\s+referred\s+to\s+as\s+the\s+principal\s+Act", body)
    if h:
        seg = body[max(0, h.start() - 300):h.start()]
        for m in reversed(list(re.finditer(r"\b(?:In|in|of|to|For|for)\s+the\s+", seg))):
            x = re.match(ACTNAME, seg[m.end():])
            if x:
                return x.group(0)
    t = re.match(r"\s*(?:The\s+)?(.+?)\s*\(Amendment\)\s*(?:\(\w+\)\s*)?Bill", title)
    if t and not re.search(r"\bLaws\b|\bActs\b|Orders", t.group(1)):
        x = re.search(rf"the\s+({re.escape(t.group(1))}\s+(?:Act|Code)\s*,?\s*\d{{4}})", body)
        if x:
            return x.group(1)
    return None


SECTION = re.compile(r"(?:(?<=\.\s)|(?<=^))(\d{1,3})\.\s+(?=[A-Z])")
TARGET = re.compile(r"\bIn\s+(?:section\s+(\d+[A-Z]*)\s*of\s+the\s+(?:principal\s+Act\b|"+ACTNAME+r")|the\s+principal\s+Act\s*,\s*in\s+"
                    r"section\s+(\d+[A-Z]*)\b|the\s+[A-Z][^()]{3,160}?,?\s+\d{4}\s*(?:\(\d+\s+of\s+\d{4}\)\s*)?\(?\s*hereinafter\s+"
                    r"referred\s+to\s+as\s+the\s+principal\s+Act\s*\)?\s*,\s*in\s+section\s+(\d+[A-Z]*)\b)")


def instructions(body):
    out = []
    for m in TARGET.finditer(body):
        sec = m.group(1) or m.group(2) or m.group(3)
        end = TARGET.search(body, m.end())
        chunk = body[m.end(): end.start() if end else min(len(body), m.end() + 4000)]
        # a whole-section substitution/insertion quotes new text that may itself contain quotes: stop there
        cut = re.search(r"the\s+following\s+(?:section|sections|sub-section|sub-sections|clause|clauses|proviso|"
                        r"Explanation)[^.]{0,40}?shall\s+be", chunk)
        scan = chunk[:cut.start()] if cut else chunk
        for x in re.finditer(rf"for\s+the\s+(?:words?|figures?|letters?|brackets?|words\s+and\s+figures?|figures\s+and\s+words)"
                             rf"(?:,\s*\w+)*\s*{Q}\s*,?\s*(?:wherever\s+they\s+occur,?\s*)?the\s+(?:words?|figures?|letters?|words\s+and\s+figures?)[^\"“]{{0,40}}?{Q}"
                             rf"\s*shall\s+be\s+substituted", scan):
            out.append({"sec": sec, "op": "substitute", "old": x.group(1), "new": x.group(2)})
        for x in re.finditer(rf"after\s+the\s+(?:words?|figures?|letters?|words\s+and\s+figures?)\s*{Q}\s*,?\s*the\s+"
                             rf"(?:words?|figures?|letters?|words\s+and\s+figures?)[^\"“]{{0,40}}?{Q}\s*shall\s+be\s+inserted", scan):
            out.append({"sec": sec, "op": "insert", "old": x.group(1), "new": x.group(2)})
        for x in re.finditer(rf"the\s+(?:words?|figures?|letters?|words\s+and\s+figures?)\s*{Q}\s*,?\s*(?:wherever\s+they\s+occur,?\s*)?"
                             rf"shall\s+be\s+omitted", scan):
            out.append({"sec": sec, "op": "omit", "old": x.group(1), "new": None})
    return out


# --- every Bill -----------------------------------------------------------------------------------------------------
manifest = {}
mp = os.path.join(bills_dir, "MANIFEST.tsv")
if os.path.exists(mp):
    for ln in open(mp).read().splitlines()[1:]:
        u, f, *_ = ln.split("\t")
        manifest[u] = os.path.join(bills_dir, "pdf", os.path.basename(f))   # paths there are relative to the fetcher
STOP = {"the", "bill", "amendment", "and", "of", "for", "in", "to", "on", "act", "a", "an"}
ORD = re.compile(r"\b(?:one|two|three|four|five|six|seven|eight|nine|ten|eleven|twelve|thirteen|fourteen|fifteen|sixteen|"
                 r"seventeen|eighteen|nineteen|twenty|thirty|forty|fifty|sixty|seventy|eighty|ninety|hundred|first|second|"
                 r"third|fourth|fifth|sixth|seventh|eighth|ninth|tenth|\w+teenth|\w+tieth|\w+dredth)\b")


def own_title(t, name):
    """The PDF prints its own short title on page 1: sansad.in now and then links one Bill's record to another's PDF."""
    short = re.split(r"\bBill\b", name, maxsplit=1)[0]         # drop ", 2016 (Amendment of section 3, etc.)"
    short = ORD.sub(" ", short.lower())                           # a Constitution Bill is renumbered when passed
    want = {w.rstrip("s") for w in re.findall(r"[a-z]+", short) if w not in STOP and len(w) > 2}
    have = re.sub(r"[^a-z]", "", t[:6000].lower())                # some PDFs print "L OK S ABHA"
    if len(have) < 100:
        return True                                               # no text layer: nothing to compare
    hit = sum(w in have or (len(w) > 6 and w[:5] in have and w[-3:] in have) for w in want)   # "Constittuion"
    return hit >= len(want) - 1 if len(want) >= 3 else hit == len(want)      # one misspelt word ("Andra") allowed


res, counts = [], collections.Counter()
seen_bill = set()
# A Bill passed by both Houses is listed by each: read it once, from the record with the most progress.
rank = lambda r: (bool(r.get("actNo") or r.get("billAssentedDate")), bool(r.get("billPassedInBothHousesFile")),
                  bool(r.get("billPassedInRSFile")), bool(r.get("billPassedInLSFile")))
recs = sorted(recs, key=rank, reverse=True)
for r in recs:
    name = r.get("billName") or ""
    bkey = (re.sub(r"[^a-z0-9]+", " ", name.lower()).strip(), r.get("billIntroducedFile") or r.get("billPassedInLSFile") or name)
    if bkey in seen_bill:
        counts["listed by both Houses: read once"] += 1
        continue
    seen_bill.add(bkey)
    if not re.search(r"\bAmendment\b", name):
        continue
    enacted = bool(r.get("actNo") or r.get("billAssentedDate"))
    status = (r.get("status") or "").lower()
    pending = not enacted and status in ("pending", "passed")
    if not enacted and not pending:
        counts["lapsed, withdrawn or negatived: not law, not checked"] += 1
        continue
    f = None
    for field in (("billPassedInBothHousesFile", "billPassedInRSFile", "billPassedInLSFile", "billIntroducedFile")
                  if enacted else ("billPassedInLSFile", "billPassedInRSFile", "billIntroducedFile")):
        u = r.get(field)
        if u and manifest.get(u) and os.path.exists(manifest[u]):
            if not own_title(text_of(manifest[u]), name):
                counts["a linked PDF is another Bill's text (sansad.in record): skipped"] += 1
                continue
            f = manifest[u]
            break
    if not f:
        counts["no text"] += 1
        continue
    body = body_of(text_of(f))
    if sum(c.isascii() and c.isalpha() for c in body) < 0.5 * max(1, len(body)):
        counts["not English"] += 1
        continue
    act = principal(body, name)
    k = find_act(act) if act else None
    if not k:
        counts["act not found" if act else "no principal Act"] += 1
        continue
    aid, secs = acts[k]
    ins = instructions(body)
    if not ins:
        counts["no quoted instruction"] += 1
        continue
    def loose(w):          # case, punctuation and -ise/-ize spelling aside
        w = re.sub(r"[^a-z0-9]+", " ", w.lower()).strip()
        return re.sub(r"iz(e|es|ed|ing|ation|ations)\b", r"is\1", w)

    for i in ins:
        s = secs.get(i["sec"])
        if s is None:
            i["result"] = "section not in India Code text"
        elif len(re.findall(r"\w+", i["old"] or "")) < 2 and (i["op"] == "omit" or not enacted):
            i["result"] = "one word: too common to place without its position"
        elif enacted:
            w = i["new"] if i["op"] != "omit" else None
            i["result"] = ("new words stand" if norm(w) in s else "new words stand, case, punctuation or spelling differs"
                           if loose(w) in loose(s) else "new words not in today's India Code text") if w else \
                ("old words gone" if norm(i["old"]) not in s else "omitted words still stand")
        else:
            i["result"] = "old words stand" if norm(i["old"]) in s else \
                "old words stand, case, punctuation or spelling differs" if loose(i["old"]) in loose(s) else "old words missing"
        counts[i["result"]] += 1
    res.append({"bill": name, "year": r.get("billYear"), "house": r.get("_listedIn"), "number": r.get("billNumber"),
                "status": r.get("status"), "enacted": enacted, "act_no": r.get("actNo"), "file": f, "amends": act,
                "act_id": aid, "instructions": ins})
# A change an enacted Bill made may have been changed again by a later Act: then the words are expected to be gone.
later = collections.defaultdict(list)
for b in res:
    if b["enacted"]:
        for i in b["instructions"]:
            later[(b["act_id"], i["sec"])].append((b["year"] or 0, b["bill"]))
for b in res:
    for i in b["instructions"]:
        if i["result"] in ("new words not in today's India Code text", "omitted words still stand"):
            after = [t for y, t in later[(b["act_id"], i["sec"])] if y > (b["year"] or 0)]
            if after:
                counts[i["result"]] -= 1
                i["result"] = "changed again later"
                i["later"] = after
                counts[i["result"]] += 1
json.dump({"listed": len(recs), "with_text": len(manifest), "bills": res, "counts": counts}, open(out, "w"), indent=1, ensure_ascii=False)
print(f"{len(res)} amending Bills checked against {len(acts)} Acts;", dict(counts.most_common()))
