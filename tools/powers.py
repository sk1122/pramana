"""Who holds which powers in the Constitution, on every day since 26 January 1950.

    python3 tools/powers.py build/Replay1950.json build/constitution1949-merged.json build/constitution-today-base.json \
        build/amendments.json build/powers.json

A power is a rule whose holder is named just before "may" ("the President may", "Parliament may by law"); a duty, one
named before "shall". Each office's count on a day is the sum over articles of the article's text in force that day.

  exact        articles in IndiaLaw.Replay1950: every version and the day it took effect (Lean proves each version)
  approximate  the rest: the 1950 text (from the 1949 scans) until the commencement of the last Amendment Act that
               changed the article, today's official text from then. An article no Act changed is today's text
               throughout (spaces and quotes aside, the same words). The share of today's rules in each tier is reported.

An Act brought into force on a day the Government notified is dated by its assent (the notification is not read).
Today's counts are on the exact official text, and Lean proves them (tools/gen_powers_lean.py).
"""
import collections, glob, json, os, re, subprocess, sys

rp_p, scan_p, today_p, am_p, out = sys.argv[1:6]

ACTORS = [
    ("President", r"the President"), ("Parliament", r"Parliament"),
    ("State Legislature", r"the Legislature of (?:a|the|that|any|every) State|the Legislature"),
    ("Governor", r"the Governor"), ("Rajpramukh", r"the Rajpramukh"),
    ("Supreme Court", r"the Supreme Court"), ("High Court", r"(?:the|a|every|any) High Court"),
    ("Election Commission", r"the Election Commission"), ("Speaker", r"the Speaker"),
    ("Chairman (Rajya Sabha)", r"the Chairman"), ("Union", r"the Union"), ("State", r"the State"),
    ("Finance Commission", r"the Finance Commission"), ("Public Service Commission", r"the (?:Union |State |Joint )?(?:Public Service )?Commission"),
    ("Panchayat/Municipality", r"(?:a|the) (?:Panchayat|Municipality)"), ("Comptroller and Auditor-General", r"the Comptroller and Auditor-General"),
]
PAT = {n: re.compile(r"\b(?:" + p + r")\s*,?\s+(may|shall)\b", re.I) for n, p in ACTORS}


def canon(t):
    t = t.replace("“", '"').replace("”", '"').replace("‘", "'").replace("’", "'")
    return re.sub(r"\s+", " ", t)


def count(t):
    c = {}
    for n, p in PAT.items():
        for m in p.finditer(t or ""):
            c[(n, m.group(1))] = c.get((n, m.group(1)), 0) + 1
    return c


# the dates of the Amendment Acts, and which articles each changed
src = open(__file__.replace("powers.py", "sunsets.py")).read()
exec(src[src.index("MONTHS = "):src.index("am = json.load")])
am = json.load(open(am_p))
touched = collections.defaultdict(set)
inserted = {}
for a in am["acts"]:
    for c in a.get("changes", []):
        n = (c.get("target") or {}).get("num")
        if n:
            touched[n].add(int(a["act"]))
        if c.get("op", "") in ("insert-articles-after", "insert-part-after", "substitute-articles", "substitute-article") and c.get("new"):
            for m in re.finditer(r'(?:^|[\s"(])(\d{1,3}[A-Z]{0,3})\.\s+[A-Z(]', c["new"]):
                inserted.setdefault(m.group(1), int(a["act"]))
when = {}
for n in sorted({x for s in touched.values() for x in s} | set(inserted.values())):
    d = dates(n)
    when[n] = d.get("force") or d.get("assent")

# the official print's footnotes: "Art. 371A ins. by the Constitution (Thirteenth Amendment) Act, 1962, s. 2 (w.e.f. 1-12-1963)."
note_born, note_gone = {}, {}
for sec in json.load(open(os.path.join(os.path.dirname(today_p), "constitution.json")))["sections"]:
    for t in sec.get("notes", []):
        for kind, store in (("ins", note_born), ("omitted", note_gone)):
            m = re.search(r"\b" + kind + r"\.? by .*?w\.\s?e\.\s?f\.\s*(\d{1,2})-(\d{1,2})-(\d{4})", t, re.I)
            if m:
                store.setdefault(sec["num"], int(m.group(3)) * 10000 + int(m.group(2)) * 100 + int(m.group(1)))
# where neither the print's notes nor the parsed instructions say: the Amendment Acts' own words
_texts = {}


def act_words(n):
    if n not in _texts:
        _texts[n] = act_text(n)
    return _texts[n]


def acts_in_order():
    ns = sorted({int(re.search(r"amend-(\d+)", f).group(1)) for f in glob.glob("sources/amendments/amend-*.pdf")})
    return ns


def omitted_by(a):
    for n in acts_in_order():
        for m in re.finditer(r"\barticles?\s+([0-9A-Z ,and to]{1,80}?)\s*(?:\(both inclusive\)\s*)?shall be omitted|"
                             r"\bOmit\s+articles?\s+([0-9A-Z ,and to]{1,80}?)(?:,?\s*both inclusive)?\s*\.", act_words(n)):
            g = m.group(1) or m.group(2)
            nums = set()
            for x, y in re.findall(r"(\d+[A-Z]*)\s+to\s+(\d+[A-Z]*)", g):
                if x.isdigit() and y.isdigit():
                    nums |= {str(k) for k in range(int(x), int(y) + 1)}
            nums |= set(re.findall(r"\d+[A-Z]*", g))
            if a in nums:
                return n
    return None


def inserted_by(a):
    for n in acts_in_order():
        if re.search(r"(?:^|[\s\"“])" + re.escape(a) + r"\.\s+[A-Z(]", act_words(n)):
            return n
    return None


rp = json.load(open(rp_p))
scan = {a["num"]: canon(a["text"]) for a in json.load(open(scan_p))["articles"]}
today = {a["num"]: canon(a["text"]) for a in json.load(open(today_p))["articles"]}
_lean = {}
for _p in glob.glob("IndiaLaw/Constitution/Text/T*.lean"):
    for _m in re.finditer(r'^def a(\S+) : T := txt!"((?:[^"\\]|\\.)*)"', open(_p).read(), re.M):
        _lean[_m.group(1)] = re.sub(r'\\(.)', r'\1', _m.group(2))
today.update({a: t for a, t in _lean.items() if a in today})  # the official text Lean holds
timeline, tier, unknown = {}, {}, []
for a in sorted(set(scan) | set(today) | {x for x in rp["articles"] if not re.match(r"S\d", x)}):
    if a in rp["articles"]:
        timeline[a] = [(int(d), canon(t or "")) for d, t in rp["versions"][a]]
        tier[a] = "exact"
    else:
        ds = [when[x] for x in touched.get(a, ()) if when.get(x)]
        if ds and a in scan:
            timeline[a] = [(19500126, scan[a]), (note_gone.get(a) if a not in today and note_gone.get(a) else max(ds), today.get(a, ""))]
        elif a in scan and a in today:
            timeline[a] = [(19500126, today[a])]
        elif a in scan:
            gone = note_gone.get(a) or (max(ds) if ds else None)
            if not gone:
                n = omitted_by(a)
                gone = n and (dates(n).get("force") or dates(n).get("assent"))
            if gone:
                timeline[a] = [(19500126, scan[a]), (gone, "")]
            else:
                unknown.append(a)
        elif a in today:
            born = when.get(inserted.get(a)) or note_born.get(a) or (min(ds) if ds else None)
            if not born:
                n = inserted_by(a)
                born = n and (dates(n).get("force") or dates(n).get("assent"))
            if born:
                timeline[a] = [(born, today[a])]
            else:
                unknown.append(a)
        tier[a] = "approximate"

days = sorted({d for v in timeline.values() for d, _ in v})
series = {}
for n, _ in ACTORS:
    series[n] = {"may": [], "shall": []}
for d in days:
    tot = collections.Counter()
    for a, v in timeline.items():
        cur = None
        for dd, t in v:
            if dd <= d:
                cur = t
        if cur:
            tot.update(count(cur))
    for n, _ in ACTORS:
        for k in ("may", "shall"):
            s = series[n][k]
            val = tot.get((n, k), 0)
            if not s or s[-1][1] != val:
                s.append((d, val))
now = collections.Counter()
share = collections.Counter()
for a, t in today.items():
    c = count(t)
    now.update(c)
    share[tier.get(a, "approximate")] += sum(c.values())
res = {"series": series, "days": days, "today": {f"{n}|{k}": v for (n, k), v in now.items()},
       "tiers": collections.Counter(tier.values()), "share_today": share, "undated_inserted": unknown,
       "per_article_today": {a: {f"{n}|{k}": v for (n, k), v in count(t).items()} for a, t in today.items() if count(t)}}
json.dump(res, open(out, "w"), ensure_ascii=False, indent=1)
for n, _ in ACTORS:
    m = series[n]["may"]
    if m:
        print(f"{n:28} may: {m[0][1]:4} in 1950 -> {m[-1][1]:4} today   shall: {series[n]['shall'][0][1] if series[n]['shall'] else 0:4} -> {series[n]['shall'][-1][1] if series[n]['shall'] else 0:4}")
print(dict(res["tiers"]), "today's rules by tier:", dict(share), "inserted articles with no date:", unknown)

# Lean: today's counts, phrase by phrase, on the official text in IndiaLaw.Constitution.Text
if len(sys.argv) > 6:
    TXT = {}
    for p in glob.glob("IndiaLaw/Constitution/Text/T*.lean"):
        for m in re.finditer(r'^def a(\S+) : T := txt!"((?:[^"\\]|\\.)*)"', open(p).read(), re.M):
            TXT[m.group(1)] = re.sub(r'\\(.)', r'\1', m.group(2))
    lits = collections.Counter()
    for a, t in TXT.items():
        for n, p in PAT.items():
            for m in p.finditer(t):
                lits[(a, n, m.group(1), m.group(0))] += 1
    L = ["import IndiaLaw.Constitution.Text\n",
         "/-! Who holds which powers today: each phrase naming an office before \"may\" or \"shall\", counted in each article of",
         "the official text. Generated by tools/powers.py. The counts on the site's chart for today are these sums. -/",
         "namespace IndiaLaw.Cases.Powers\nopen IndiaLaw.Txt\n"]
    tot = collections.Counter()
    for k, ((a, n, kind, lit), c) in enumerate(sorted(lits.items())):
        L.append(f"/-- art. {a}: {n}, {kind} -/\ntheorem p{k} : (IndiaLaw.Constitution.Text.a{a}.occurrences txt!{json.dumps(lit, ensure_ascii=False)}).length = {c} := by decide +kernel")
        tot[(n, kind)] += c
    L.append("\nend IndiaLaw.Cases.Powers\n")
    open(sys.argv[6], "w").write("\n".join(L))
    res["today_proved"] = {f"{n}|{k}": v for (n, k), v in tot.items()}
    json.dump(res, open(out, "w"), ensure_ascii=False, indent=1)
    print(len(lits), "phrase counts for Lean;", {f"{n}|{k}": v for (n, k), v in tot.items() if n in ("President", "Parliament", "State Legislature", "Governor")})
