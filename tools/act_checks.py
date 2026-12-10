"""Checks over every central Act in a corpus directory: fines that were never raised, and names that no longer exist.

    python3 tools/act_checks.py <corpus dir>[:<more dirs>] build/act-checks.json

Fines: every "fine which may extend to …", "fine not exceeding …", "fine of …" with an amount in words or figures
("fifty rupees", "rupees five hundred", "Rs. 500", "₹ 10,000", "two lakh rupees"), read to a number of rupees. A fine
is recorded with the year of the Act; the section's text in the corpus is the one in force, so a fine still printed
at ₹50 in an Act of 1960 has not been raised since.

Old names: words for offices, territories and States that the law itself has replaced, each with the Act or order
that replaced it and the date. A mention is out of date wording, not always broken: the General Clauses Act and the
Adaptation of Laws Orders read many old names as the new ones. The report says which.
"""
import json, re, sys, glob, os, collections

dirs, out = sys.argv[1].split(":"), sys.argv[2]

U = {"one": 1, "two": 2, "three": 3, "four": 4, "five": 5, "six": 6, "seven": 7, "eight": 8, "nine": 9, "ten": 10,
     "eleven": 11, "twelve": 12, "thirteen": 13, "fourteen": 14, "fifteen": 15, "sixteen": 16, "seventeen": 17,
     "eighteen": 18, "nineteen": 19, "twenty": 20, "thirty": 30, "forty": 40, "fifty": 50, "sixty": 60,
     "seventy": 70, "eighty": 80, "ninety": 90, "a": 1, "an": 1}
M = {"hundred": 100, "thousand": 1000, "lakh": 100000, "lakhs": 100000, "crore": 10 ** 7, "crores": 10 ** 7}
WORD = r"(?:one|two|three|four|five|six|seven|eight|nine|ten|eleven|twelve|thirteen|fourteen|fifteen|sixteen|" \
       r"seventeen|eighteen|nineteen|twenty|thirty|forty|fifty|sixty|seventy|eighty|ninety|hundred|thousand|lakhs?|" \
       r"crores?|and|a|an)"
WORDS = rf"{WORD}(?:[\s-]+{WORD})*"
FIG = r"(?:\d{1,3}(?:,\d{2,3})+|\d+)(?:\.\d+)?(?:\s*(?:lakhs?|crores?)\b)?"
AMT = re.compile(
    rf"\bfine\s+(?:which\s+may\s+extend\s+to|not\s+exceeding|of|up\s*to|extending\s+to|not\s+less\s+than)\s+"
    rf"(?:(?P<cur1>rupees|Rs\.?|₹)\s*(?P<a1>{FIG}|{WORDS})(?:\s+rupees)?|(?P<a2>{FIG}|{WORDS})\s+(?P<cur2>rupees|Rs\.?))",
    re.I)


def words_to_n(s):
    s = s.lower().replace(",", "")
    m = re.fullmatch(r"([\d.]+)\s*(lakhs?|crores?)?", s)
    if m:
        v = float(m.group(1)) if "." in m.group(1) else int(m.group(1))
        return v * (M[m.group(2)] if m.group(2) else 1)
    total, cur = 0, 0
    for w in re.split(r"[\s-]+", s):
        if w == "and" or not w:
            continue
        if w in U:
            cur += U[w]
        elif w in M:
            if M[w] == 100:
                cur = max(cur, 1) * 100
            else:
                total += max(cur, 1) * M[w]
                cur = 0
        else:
            return None
    return total + cur


OLD = [  # (pattern, what it was, replaced by, how, date)
    (r"\bGovernor[- ]General\b", "Governor-General", "President / Central Government",
     "Constitution, art. 366 and the Adaptation of Laws Order, 1950", "1950-01-26"),
    (r"\bHer Majesty\b|\bHis Majesty\b|\bthe Crown\b", "the Crown", "the Union / the Government",
     "Adaptation of Laws Order, 1950", "1950-01-26"),
    (r"\bBritish India\b", "British India", "India / the territory of India", "Adaptation of Laws Order, 1950",
     "1950-01-26"),
    (r"\bPart [ABC] States?\b", "Part A/B/C States", "States and Union territories",
     "Constitution (Seventh Amendment) Act, 1956", "1956-11-01"),
    (r"\bRajpramukh\b", "Rajpramukh", "Governor", "Constitution (Seventh Amendment) Act, 1956", "1956-11-01"),
    (r"\bState of Bombay\b", "State of Bombay", "Maharashtra and Gujarat", "Bombay Reorganisation Act, 1960",
     "1960-05-01"),
    (r"\bState of Madras\b", "State of Madras", "Tamil Nadu", "Madras State (Alteration of Name) Act, 1968",
     "1969-01-14"),
    (r"\bState of Mysore\b", "State of Mysore", "Karnataka", "Mysore State (Alteration of Name) Act, 1973",
     "1973-11-01"),
    (r"\bLaccadive, Minicoy and Amindivi Islands\b", "Laccadive, Minicoy and Amindivi Islands", "Lakshadweep",
     "Laccadive, Minicoy and Amindivi Islands (Alteration of Name) Act, 1973", "1973-11-01"),
    (r"\bUttaranchal\b", "Uttaranchal", "Uttarakhand", "Uttaranchal (Alteration of Name) Act, 2006", "2007-01-01"),
    (r"\bPondicherry\b", "Pondicherry", "Puducherry", "Pondicherry (Alteration of Name) Act, 2006", "2006-10-01"),
    (r"\bOrissa\b", "Orissa", "Odisha", "Orissa (Alteration of Name) Act, 2011", "2011-11-01"),
    (r"\bState of Jammu and Kashmir\b", "State of Jammu and Kashmir", "Union territories of Jammu and Kashmir and Ladakh",
     "Jammu and Kashmir Reorganisation Act, 2019", "2019-10-31"),
    (r"\bIndian Penal Code\b", "Indian Penal Code", "Bharatiya Nyaya Sanhita, 2023", "Bharatiya Nyaya Sanhita, 2023, s. 358",
     "2024-07-01"),
    (r"\bCode of Criminal Procedure, 1973\b|\bCode of Criminal Procedure, 1898\b", "Code of Criminal Procedure",
     "Bharatiya Nagarik Suraksha Sanhita, 2023", "Bharatiya Nagarik Suraksha Sanhita, 2023, s. 531", "2024-07-01"),
    (r"\bIndian Evidence Act, 1872\b", "Indian Evidence Act, 1872", "Bharatiya Sakshya Adhiniyam, 2023",
     "Bharatiya Sakshya Adhiniyam, 2023, s. 170", "2024-07-01"),
]
OLD_RE = [(re.compile(p), *rest) for p, *rest in OLD]

fines, old = [], []
acts = 0
for d in dirs:
    for f in sorted(glob.glob(os.path.join(d, "*.json"))):
        a = json.load(open(f))
        if "sections" not in a:
            continue
        acts += 1
        title = a.get("act") or a.get("title") or a["id"]
        year = re.search(r"(1[789]\d\d|20\d\d)\s*$", title)
        year = int(year.group(1)) if year else None
        for s in a["sections"]:
            if s.get("omitted") in (True, "True"):
                continue
            t = re.sub(r"\s+", " ", s.get("text") or "")
            for m in AMT.finditer(t):
                amt = m.group("a1") or m.group("a2")
                n = words_to_n(amt)
                if n is None or n == 0:
                    continue
                before, after = t[max(0, m.start() - 40):m.start()], t[m.end():m.end() + 60]
                daily = bool(re.search(r"\b(?:additional|further)\s*$", before) or
                             re.match(r"\s*(?:rupees\s*)?(?:for\s+(?:each|every)\s+day|per\s+day|a\s+day)", after))
                lead = m.group(0).lower()
                bound = ("min" if re.match(r"fine\s+not\s+less\s+than", lead) else
                         "max" if re.match(r"fine\s+(?:which\s+may\s+extend\s+to|not\s+exceeding|up\s*to|extending\s+to)", lead) else "fixed")
                if re.search(r"not\s+exceeding\s*$|extend\s+to\s*$", before) and bound == "fixed":
                    bound = "max"
                fines.append({"act": a["id"], "title": title, "year": year, "section": str(s["num"]),
                              "words": m.group(0), "rupees": n, "per_day": daily, "bound": bound,
                              "context": t[max(0, m.start() - 200):m.end() + 80]})
            for rx, was, now, how, date in OLD_RE:
                for m in rx.finditer(t):
                    old.append({"act": a["id"], "title": title, "year": year, "section": str(s["num"]),
                                "words": m.group(0), "was": was, "now": now, "by": how, "since": date})

small = [x for x in fines if x["rupees"] <= 100 and not x["per_day"] and x["bound"] == "max"]
by_old = collections.Counter(x["was"] for x in old)
acts_old = collections.defaultdict(set)
for x in old:
    acts_old[x["was"]].add(x["act"])
json.dump({"acts": acts, "fines": fines, "fines_100_or_less": len(small), "old_names": old,
           "old_name_acts": {k: len(v) for k, v in acts_old.items()}}, open(out, "w"), indent=1, ensure_ascii=False)
print(f"{acts} Acts: {len(fines)} fines read, {len(small)} of ₹100 or less "
      f"(smallest {min(fines, key=lambda x: x['rupees'])['rupees'] if fines else '-'}); "
      f"{len(old)} mentions of old names in {len({x['act'] for x in old})} Acts")
print({k: len(v) for k, v in sorted(acts_old.items(), key=lambda kv: -len(kv[1]))})
