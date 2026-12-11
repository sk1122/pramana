"""Grade every finding the site reports by how it was established, from evidence in the repository.

    python3 tools/grade_findings.py build/site-full.html data/finding-grades.json

Four grades, strongest first:
  p  proved             a Lean theorem states the fault itself, about the words of the law as held
  m  proved of a model  a theorem proves it of a hand-written model of a rule (or of hand-read data), not of the words
  c  checked by program a Python check over the official text found it, with no theorem stating it
  r  read               found by reading, with no mechanical check

A grade is given only from evidence found here: a theorem named in a .lean file (read as text, not run), or the
script that produced the row. Where a row has no matching theorem it falls to "checked by program". Nothing is
upgraded by default; in doubt, the lower grade. The .lean files are read as text: the theorems are taken to be
checked by the last `lake build`, which this script does not run.
"""
import collections, glob, json, re, sys

full_p, out_p = sys.argv[1:3]
src = open(full_p).read()
i = src.index("const D=")
D = json.loads(src[i + 8:src.index("\n", i)].rstrip(";"))
L = lambda p: open(p).read()
NAME = {"p": "proved", "m": "proved of a model", "c": "checked by program", "r": "read"}

FINDINGS = {}   # id -> {grade, claim, evidence, where}
FLAGS = collections.Counter()


def add(fid, grade, claim, evidence, where):
    assert grade in NAME, grade
    FINDINGS[fid] = {"grade": NAME[grade], "g": grade, "claim": claim, "evidence": evidence, "where": where}
    return grade


def addk(fid, *a):
    """As add, for a finding the page generator labels by key: returns its id."""
    add(fid, *a)
    return fid


def has_thm(path, name):
    return re.search(r"(?m)^theorem " + re.escape(name) + r"\b", L(path)) is not None


# --- headline and single findings, graded by hand from the theorem each one names --------------------------------
S = {}  # key -> finding id, for the labels the page generator places
CESS = "IndiaLaw/Cases/Cess.lean"
assert has_thm(CESS, "rounded_poorer")
S["cess"] = addk("cess", "m", "Income-tax Act 2025: every income from ₹12,00,125 to ₹12,73,929 keeps less after tax and cess than ₹12 lakh",
                f"{CESS}:rounded_poorer, of the hand-written arithmetic `slab`, `afterRebate`, `payable`, `payR` (ss. 202(1), 156(2), "
                "516; Finance Act 2026 s. 3(15)); the words are quoted but the rule is a model", "index.html, bills.html#bills")
SUN = "IndiaLaw/Constitution/Sunsets.lean"
assert has_thm(SUN, "a334_1_linked") and has_thm(SUN, "a334_1_today")
S["sunsets"] = addk("a334-extended", "p", "Article 334's ten-year limit was extended seven times, now to 2030",
                   f"{SUN}:a334_1_linked (each Act replaces exactly the words the one before put there) and a334_1_today (the last words stand in today's print)",
                   "index.html, constitution.html#limits")
assert has_thm(SUN, "a334_1_45_revived")
S["lapse1980"] = addk("a334-lapse-1980", "m", "Reserved seats lapsed from 25 January to 14 April 1980",
                     f"{SUN}:a334_1_45_revived, over the hand-written `ends` (N years end on 25 January of 1950 + N) and "
                     "`revivedAfterLapse`, with assent and commencement dates read from the Acts", "index.html, constitution.html#limits")
BILLS = "IndiaLaw/Constitution/Bills.lean"
S["bill132"] = addk("bill-132", "p", "The 132nd Amendment Bill, applied to today's text, ends rules the Constitution states today",
                   f"{BILLS}:b132_breaks_* (each test's words occur nowhere in the amended text)", "index.html, bills.html#bills")
FINES = "IndiaLaw/Acts/Fines.lean"
S["fine2"] = addk("fine-2", "p", "Delhi Primary Education Act 1960 s. 18: a fine of at most ₹2",
                 f"{FINES}:fine0_stands, fine0_is_max", "index.html, laws.html#fines")
CUST = "IndiaLaw/Cases/Custody.lean"
assert has_thm(CUST, "never_removed") and has_thm(CUST, "most_in_a_term")
S["custody"] = addk("bill-130-custody", "m", "130th Bill: custody on 29 days in every 30 never removes a Minister",
                   f"{CUST}:never_removed, most_in_a_term, of a hand-written model of custody days; the Bill's words are proved in words_75, words_164, words_239AA",
                   "bills.html#bills")
UT = "IndiaLaw/Cases/UnexpiredTerm.lean"
assert has_thm(UT, "never_full")
S["unexpired"] = addk("bill-129-term", "m", "129th Bill: no House after an early dissolution lives five years",
                     f"{UT}:never_full, pairs, of a hand-written model of the term (the reading of the words is not settled by the proof)", "bills.html#bills")
HS = "IndiaLaw/Cases/HalfSeats.lean"
assert has_thm(HS, "no_exact_increase")
S["halfseats"] = addk("bill-132-half-seats", "m", "132nd Bill: fifty per cent more seats is not a whole number for odd counts",
                     f"{HS}:no_exact_increase, lok_odd, assembly_odd, over seat counts entered from the Representation of the People Act, 1950 "
                     "(data/seats/rp-act-1950-schedules.tsv); the Bill's words are not quoted in the module", "bills.html#bills")
CS = "IndiaLaw/Findings/CompanySecretaries.lean"
assert has_thm(CS, "cited_sections_not_in_force")
S["compsec"] = addk("company-secretaries-20a-20b", "m", "Company Secretaries Act ss. 2(1)(j), 39(2)(p), (pa) cite ss. 20A, 20B, not in force",
                   f"{CS}:cited_sections_not_in_force, citing_words_in_force, cited_sections_absent, over a hand-written schedule of S.O. 2184(E) and "
                   "hand-written citations; not proved: that no later notification exists", "laws.html#checked")
SS = "IndiaLaw/Constitution/SixthScheduleStates.lean"
assert has_thm(SS, "dangling_resolve_nowhere")
S["sixth20ba"] = addk("sixth-schedule-20ba", "m", "Sixth Schedule para. 20BA (Assam) cites para. 9(3), which exists only in Tripura and Mizoram",
                     f"{SS}:dangling_resolve_nowhere, over the hand-entered table of which State each paragraph applies in "
                     "(data/constitution/sixth-schedule-applications.tsv)", "laws.html#checked")
FLT = "IndiaLaw/Faults.lean"
assert all(has_thm(FLT, f"wrong_level_{k}") for k in range(3))
OM = "IndiaLaw/Constitution/Omitted.lean"
assert has_thm(OM, "cite_omitted_articles")
S["omitted"] = addk("omitted-articles-cited", "p", "The Constitution still cites articles printed as omitted",
                   f"{OM}:cite_omitted_articles (the citing article is in force, the cited one omitted, the reference does not resolve)",
                   "constitution.html#refs")
LIM = "IndiaLaw/Cases/Limits1949.lean"
S["limits"] = addk("limits-1950-still-printed", "p", "Time limits of 1950 that ran out are still printed",
                  f"{LIM}:l*_today for each limit marked 'stands' (its words stand in today's text)", "constitution.html#limits")
S["pending"] = addk("pending-never-in-force", "c", "Amendments recorded as made but never brought into force",
                   "tools/load_constitution.py keeps the official print's footnotes; tools/gen_site.py selects those saying 'date (yet) to be notified'. "
                   "IndiaLaw/Constitution/Pending.lean holds the notes as data, with no theorem", "constitution.html#pending")
S["replayed"] = addk("constitution-changes-replayed", "p", "Every change to the replayed provisions since 1950, dated",
                    "IndiaLaw/Replay1950.lean: each history replayed step by step ends in today's official text", "constitution.html#amend")
S["presidentpowers"] = addk("president-powers-grew", "c", "The President's powers (\"the President may\") grew since 1950",
                           "tools/powers.py counts holders before \"may\" on every day; today's counts are proved in IndiaLaw/Cases/Powers.lean, "
                           "the growth from 1950 is not", "constitution.html#powers")
S["pmbnone"] = addk("pmb-none-passed", "c", "No Private Member's Bill to amend the Constitution became law",
                   "tools/pmb_summary.py over sansad.in's records (thin before 1990)", "bills.html#pmb")
S["pmbbreaks"] = addk("pmb-break-rules", "p", "Members' Bills that would end a rule the Constitution has today",
                     "IndiaLaw/Bills/Members.lean:bm*_breaks_* (each rule's words occur nowhere in the amended text)", "bills.html#pmb")
S["billnewwords"] = addk("bills-new-words-missing", "c", "Enacted amendments whose new words are not in today's India Code text",
                        "tools/bill_check.py; not each is proved in IndiaLaw/Bills/Checks.lean, and many are later amendments, not faults", "bills.html#allbills")
S["codes"] = addk("old-codes-dead-citations", "m", "Citations of the repealed criminal codes; some point at provisions the new codes do not have",
                 "IndiaLaw/Stale/Cites*.lean:dead and IndiaLaw/Stale.lean, given the hand-read concordance (data/concordance/checked.tsv); "
                 "the citations are found by tools/stale_refs.py", "laws.html#codes")
S["actpowers"] = addk("central-government-powers", "c", "The Central Government holds the most powers in central law",
                     "tools/act_rules_all.py reads who acts; each rule's quote is proved to stand, but its holder is a reading by the script",
                     "laws.html#power")
S["oldnames"] = addk("old-names-central", "c", "Central Acts still use names of States and offices that are gone",
                    "tools/act_checks.py over the official India Code text (old_names)", "laws.html#names")
S["finesmall"] = addk("fines-never-raised", "c", "Fines set decades ago were mostly never raised",
                     "tools/act_checks.py reads every fine; those of ₹100 or less are proved one by one in IndiaLaw/Acts/Fines.lean (below)",
                     "laws.html#fines")
S["states-codes"] = addk("states-old-codes", "c", "State Acts still name the replaced criminal codes", "tools/states_summary.py", "states.html#st-codes")
S["states-names"] = addk("states-old-names", "c", "State Acts use names that are gone", "tools/states_summary.py", "states.html#st-names")
S["states-fines"] = addk("states-small-fines", "c", "State offences with a fine of ₹100 or less", "tools/states_summary.py", "states.html#st-names")
S["flags"] = addk("script-flags", "c", "What the fixed checks flag, before anyone has checked", "tools/check.py, tools/refs.py", "laws.html#flags")
S["checkedpair"] = addk("two-provisions-point-at-nothing", "m", "Two provisions in force point at law that does not exist",
                       "the lower of the two findings it counts: company-secretaries-20a-20b and sixth-schedule-20ba", "laws.html#checked")

# --- rows ---------------------------------------------------------------------------------------------------------
ROWS = {}

# dead citations of the repealed codes: proved dead in Stale/Cites<N>.lean, given the concordance
dead_txt = {p: L(p) for p in glob.glob("IndiaLaw/Stale/Cites*.lean")}
ROWS["dead"] = []
for k, d in enumerate(D.get("stale", {}).get("dead", [])):
    # the site's row carries the section number only ("22" for s.22A): match the number and any letters after it
    pat = re.compile(r'\("' + re.escape(d["act"]) + r'", "' + re.escape(str(d["sec"])) + r'[A-Z]*", "\w+", "[^"]*"\)')
    hit = [p for p, t in sorted(dead_txt.items()) if (m_ := re.search(r'theorem dead :.*?:= by', t, re.S)) and pat.search(m_.group(0))]
    if hit:
        g = add(f"dead-{k}", "m", f"{d['t']} s.{d['sec']} cites {d['words'][:80]}: no successor", f"{hit[0]}:dead, given data/concordance/checked.tsv", "laws.html#codes")
        ROWS["dead"].append([g, f"{hit[0]}:dead (given the concordance)"])
    else:
        g = add(f"dead-{k}", "c", f"{d['t']} s.{d['sec']}: no successor", "tools/stale_refs.py, tools/concordance.py", "laws.html#codes")
        ROWS["dead"].append([g, "tools/stale_refs.py"])

# citations of omitted articles
om = L(OM)
ROWS["omitted"] = []
for k, r in enumerate(D.get("omitted_refs", [])):
    ok = f'⟨"coi", "{r["src"]}", "{r["path"]}"⟩, ⟨"coi", "{r["to"]}"' in om
    g = add(f"omitted-{k}", "p" if ok else "c", f"art. {r['src']}{r['path']} cites art. {r['to']}, omitted",
            f"{OM}:cite_omitted_articles" if ok else "tools/const_refs.py", "constitution.html#refs")
    ROWS["omitted"].append([g, f"{OM}:cite_omitted_articles" if ok else "tools/const_refs.py"])

# wrong-level references (flags): only BNSS 286(f) has a theorem stating that the words as written name no provision
ROWS["wrong"] = []
for k, w in enumerate(D.get("wrong", [])):
    if w["a"].startswith("Bharatiya Nagarik") and w["s"] == "286(f)":
        g, ev = "p", f"{FLT}:wrong_level_0, wrong_level_1, wrong_level_2"
    else:
        g, ev = "c", ("tools/refs.py reads the level; loose_resolve in IndiaLaw/Corpus/R/<Act>.lean proves only that the provision "
                      "meant exists, not that the words as written name nothing")
    ROWS["wrong"].append([g, ev])
    FLAGS["wrong level word: " + NAME[g]] += 1

# Disaster Management Act s.41A(6) Expl.: proved, shown on the How sure page's list only through the README; recorded
DM = "IndiaLaw/Constitution/Acts/DisasterManagementAct2005.lean"
if has_thm(DM, "wrong_level_0"):
    add("disaster-management-243q", "p", "Disaster Management Act 2005 s. 41A(6) Expl. cites 'clause (c) of article 243Q', which has no clause (c)",
        f"{DM}:wrong_level_0", "README only (not on the site)")

# pending amendments
ROWS["pending"] = []
for k, p in enumerate(D.get("pending", [])):
    g = add(f"pending-{k}", "c", f"art. {p['art']}: {p['act']} Amendment {p['year']}, never in force", "tools/load_constitution.py footnotes; no theorem", "constitution.html#pending")
    ROWS["pending"].append([g, "tools/load_constitution.py (footnotes); Pending.lean is data"])

# 1950 time limits: a finding only where the words still stand
lim = L(LIM)
ROWS["limits"] = []
for k, r in enumerate(D.get("limits", [])):
    if r.get("today") != "stands":
        ROWS["limits"].append(None)
        continue
    m = re.search(r'Article ' + re.escape(r["art"]) + r': "' + re.escape(r["words"]) + r'"[^\n]*today: stands\. -/\n(?:cite [^\n]*\n)?theorem (l\d+_today) : [^\n]*\.has ', lim)
    if m:
        g = add(f"limit-{k}", "p", f"art. {r['art']}: \"{r['words']}\" ran out {r['ended'][:4]}, still printed", f"{LIM}:{m.group(1)}", "constitution.html#limits")
        ROWS["limits"].append([g, f"{LIM}:{m.group(1)}"])
    else:
        g = add(f"limit-{k}", "c", f"art. {r['art']}: still printed", "tools/gen_limits_lean.py", "constitution.html#limits")
        ROWS["limits"].append([g, "tools/gen_limits_lean.py"])

# the tests each Government Bill breaks
bl = L(BILLS)
ROWS["bills"] = {}
for b in D.get("bills", []):
    for x in b["broken"]:
        name = f"b{b['n']}_breaks_{x['id']}"
        g = add(f"bill-{b['n']}-{x['id']}", "p" if has_thm(BILLS, name) else "c", f"Bill {b['n']}: no longer true that {x['says']}",
                f"{BILLS}:{name}" if has_thm(BILLS, name) else "tools/gen_bills_lean.py", "bills.html#bills")
        ROWS["bills"][f"{b['n']}|{x['id']}"] = [g, f"{BILLS}:{name}" if g == "p" else "tools/gen_bills_lean.py"]

# Members' Bills that break a rule
MEM = "IndiaLaw/Bills/Members.lean"
ROWS["pmbc"] = []
mem = L(MEM)
MNUM = {(h, no): m for h, no, m in re.findall(r"/-! ## .*?\((Lok Sabha|Rajya Sabha), Bill No\. ([\w-]+),[^\n]*\ndef bm(\d+)_", mem)}
for k, b in enumerate((D.get("pmbc") or {}).get("breaks", [])):
    mn = MNUM.get((b["house"], str(b["no"])), "?")
    names = [f"bm{mn}_breaks_{t}" for t in b["breaks"]]
    ok = all(has_thm(MEM, n) for n in names)
    g = add(f"pmb-{b['no']}", "p" if ok else "c", f"{b['bill']} would end {', '.join(b['breaks'])}",
            f"{MEM}:{', '.join(names)}" if ok else "tools/pmb_const.py", "bills.html#pmb")
    ROWS["pmbc"].append([g, f"{MEM}:{', '.join(names)}" if ok else "tools/pmb_const.py"])

# pending Bills whose quoted words the Act does not contain
chk = L("IndiaLaw/Bills/Checks.lean")
ROWS["billrows"] = []
for k, r in enumerate((D.get("billchk") or {}).get("rows", [])):
    m = re.search(r'theorem (c\d+) : s\d+\.occurrences txt!"' + re.escape(r["old"].replace('"', '\\"')) + r'" = \[\]', chk)
    g = add(f"billrow-{k}", "p" if m else "c", f"{r['b']}: \"{r['old'][:60]}\" not in {r['a']} s. {r['s']}",
            f"IndiaLaw/Bills/Checks.lean:{m.group(1)}" if m else "tools/bill_check.py", "bills.html#allbills")
    ROWS["billrows"].append([g, f"IndiaLaw/Bills/Checks.lean:{m.group(1)}" if m else "tools/bill_check.py"])

# fines of ₹100 or less: proved one by one where Fines.lean has them
fl = L(FINES)
ROWS["fines"] = {}
for f in D.get("fines", []):
    if f["r"] > 100:
        continue
    key = f"{f['t']}|{f['s']}|{f['r']}"
    m = re.search(r"/-- (?:The )?" + re.escape(f["t"]) + r", s\. " + re.escape(str(f["s"])) + r": a fine of at most ₹" + str(f["r"]) + r"\. -/\ndef (ctx\d+)", fl)
    if m:
        n = m.group(1)[3:]
        g = add(f"fine-{key}", "p", f"{f['t']} s. {f['s']}: fine of at most ₹{f['r']}", f"{FINES}:fine{n}_stands, fine{n}_is_max", "laws.html#fines")
        ROWS["fines"][key] = [g, f"{FINES}:fine{n}_stands, fine{n}_is_max"]
    else:
        g = add(f"fine-{key}", "c", f"{f['t']} s. {f['s']}: fine of at most ₹{f['r']}", "tools/act_checks.py", "laws.html#fines")
        ROWS["fines"][key] = [g, "tools/act_checks.py (no theorem found)"]

# old names in central Acts, one finding per name
ROWS["old"] = []
for k, o in enumerate(D.get("old", [])):
    g = add(f"oldname-{k}", "c", f"\"{o['was']}\" still used {o['n']} times in {o['acts']} Acts", "tools/act_checks.py (old_names)", "laws.html#names")
    ROWS["old"].append([g, "tools/act_checks.py"])

# per-Act flags in the lookup: graded by kind (the wrong-level ones as above)
FLAGKIND = {}
for kind, n in D.get("flags", []):
    if kind == "wrong level word":
        continue
    FLAGKIND[kind] = ["c", "tools/check.py" + (", tools/refs.py" if "cites" in kind else "")]
    FLAGS[kind + ": checked by program"] += n
WRONGK = {f"{w['a']}|{w['s']}": ROWS["wrong"][k] for k, w in enumerate(D.get("wrong", []))}

# a label that sums up rows graded one by one (or repeats one of them) is not counted again; nor is what the site does not show
SUMMARY = {"omitted-articles-cited", "limits-1950-still-printed", "bill-132", "pmb-break-rules", "fines-never-raised", "old-codes-dead-citations",
           "two-provisions-point-at-nothing", "old-names-central", "script-flags", "fine-2", "pending-never-in-force"}
FINDINGS.pop("disaster-management-243q", None)   # proved (Constitution/Acts/DisasterManagementAct2005.lean:wrong_level_0) but not on the site
for k, v in FINDINGS.items():
    if k in SUMMARY:
        v["summary"] = True
counts = collections.Counter(v["grade"] for k, v in FINDINGS.items() if k not in SUMMARY)
out = {
    "about": "Grades of the findings the site reports, by tools/grade_findings.py. Evidence names a theorem (file:name), read as text "
             "from the .lean files, or the script that found the row. Flags are kept apart: the site calls them not yet findings.",
    "grades": {
        "proved": "a Lean theorem states the fault itself, about the words of the law as held",
        "proved of a model": "a theorem proves it of a hand-written model of a rule, not of the words",
        "checked by program": "a Python check over the official text found it, with no theorem stating it",
        "read": "found by reading, with no mechanical check"},
    "counts": {NAME[g]: counts.get(NAME[g], 0) for g in "pmcr"},
    "flag_counts": dict(FLAGS),
    "findings": FINDINGS,
    "labels": S,
    "rows": ROWS,
    "flagkind": FLAGKIND,
    "wrongk": WRONGK,
}
json.dump(out, open(out_p, "w"), ensure_ascii=False, indent=1)
print("findings by grade:", out["counts"], "| flags:", dict(FLAGS))
