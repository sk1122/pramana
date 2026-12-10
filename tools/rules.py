"""Read the rules of the Constitution: every "may", "shall", "shall not", "no … shall" and "right", who it is
addressed to, and whom it acts on. Each rule carries the exact words it was read from, so Lean can check the quote.

    python3 tools/rules.py build/constitution.json build/constitution-rules.json

A rule is one modal phrase in one subdivision. A lead-in that ends in a dash ("All citizens shall have the right—")
gives one rule for each of the clauses under it ("(a) to freedom of speech and expression;" …), with the same quote.

Kinds:
  power        may / shall have (the) power / is empowered / may by law
  duty         shall + a verb (not be deemed / construed / include / mean); it shall be the duty of
  prohibition  shall not / no … shall / may not
  right        shall have the right / right to / shall be entitled / shall be free
  definition   shall be deemed / shall be construed / shall include / shall mean / means
  establishes  there shall be / shall consist of / shall be (a status)
  saving       nothing in … shall / notwithstanding … shall (a rule that keeps another rule alive)
This is a reading by pattern, not by a lawyer; the patterns are the whole of it and are listed here and in Rules.lean.
"""
import json, re, sys, collections

doc = json.load(open(sys.argv[1]))
out_path = sys.argv[2]
# "python3 tools/rules.py build/acts/bns.json build/bns-rules.json Bns": an Act instead of the Constitution. The rules
# go to IndiaLaw/Acts/Rules/<Id>/, with the section texts held there; kinds add "penalty" ("shall be punished with").
ACT = sys.argv[3] if len(sys.argv) > 3 else None


def clean(t):
    t = re.sub(r"\d*\[", "", t)
    t = t.replace("]", "")
    return re.sub(r"[ \t]+", " ", t).strip()


ACTORS = [
    "President", "Vice-President", "Prime Minister", "Council of Ministers", "Parliament", "House of the People",
    "Council of States", "Deputy Speaker", "Speaker", "Deputy Chairman", "Chairman", "Attorney-General for India",
    "Attorney-General", "Comptroller and Auditor-General", "Supreme Court", "Chief Justice of India",
    "Chief Justice", "High Court", "Governor", "Chief Minister", "Legislature of the State", "Legislature of a State",
    "Legislature of any State", "Legislative Assembly", "Legislative Council", "Advocate-General",
    "Government of India", "Government of the State", "Government of a State", "State Government",
    "Election Commission", "Chief Election Commissioner", "Finance Commission", "Union Public Service Commission",
    "State Public Service Commission", "Public Service Commission", "National Commission for Scheduled Castes",
    "National Commission for Scheduled Tribes", "National Commission for Backward Classes", "Administrator",
    "Lieutenant Governor", "Gram Sabha", "Panchayat", "Municipality", "Inter-State Council",
    "Goods and Services Tax Council", "Rajpramukh", "Union territory", "Union territories", "District Council", "Regional Council", "Union", "State",
    "citizens", "citizen", "person", "minorities", "court", "Judge", "Commission", "Legislature",
]
if ACT:
    ACTORS += ["Magistrate of the first class", "Magistrate of the second class", "Chief Judicial Magistrate",
               "Judicial Magistrate", "Executive Magistrate", "District Magistrate", "Magistrate", "Court of Session",
               "Sessions Judge", "Court", "officer in charge of a police station", "police officer", "Superintendent of Police",
               "investigating officer", "Public Prosecutor", "accused", "Central Government", "Whoever", "whoever",
               "witness", "complainant", "victim", "Government"]
ACT_RE = re.compile(r"\b(" + "|".join(re.escape(a) for a in sorted(ACTORS, key=len, reverse=True)) + r")s?\b")


def canon(a):
    return {"citizens": "citizen", "Union territories": "Union territory", "Attorney-General for India": "Attorney-General",
            "Legislature of a State": "Legislature of the State", "Legislature of any State": "Legislature of the State",
            "Government of a State": "Government of the State", "State Government": "Government of the State",
            "Judge": "Judge", **({"court": "Court", "whoever": "Whoever"} if ACT else {})}.get(a, a)


# modal phrase patterns, tried in order at each position; group "m" is the modal, the rule's kind follows
PATS = ([("penalty", re.compile(r"\b(?P<m>shall be punished|shall be punishable|shall also be liable to fine|"
                               r"shall be liable to fine|shall also be liable to|shall be liable to)\b"))] if ACT else []) + [
    ("saving", re.compile(r"\b(?P<m>Nothing in (?:this|that|the|any|sub-clause|clause|article)[^.;:—]{0,120}?shall)\b")),
    ("prohibition", re.compile(r"\b(?P<m>No [^.;:—]{1,120}?shall)\b")),
    ("prohibition", re.compile(r"\b(?P<m>shall not|may not)\b")),
    ("right", re.compile(r"\b(?P<m>shall have the right|shall have a right|shall be entitled|shall be free|"
                         r"have the right|has the right|right to)\b")),
    ("power", re.compile(r"\b(?P<m>shall have (?:the )?power|shall have powers|shall be empowered|is empowered|"
                         r"may by law|may by order|may by rules|may by regulations|may)\b")),
    ("definition", re.compile(r"\b(?P<m>shall be deemed|shall be construed|shall include|shall mean|means|includes)\b")),
    ("establishes", re.compile(r"\b(?P<m>There shall be|there shall be|shall consist of)\b")),
    ("duty", re.compile(r"\b(?P<m>it shall be the duty of|shall be the duty of|shall)\b")),
]
NOT_RULE = re.compile(r"(as the case may be|as may be|may be prescribed|may be specified|may be determined|"
                      r"may be made|that may be|which may be|may be,|as he may|as it may|as they may|whatever may|"
                      r"may have been|may hereafter)$")


def find_rules(seg):
    """(start, end, kind, modal) for each modal phrase in a segment, left to right, no overlaps."""
    found = []
    taken = []
    for kind, pat in PATS:
        for m in pat.finditer(seg):
            s, e = m.start("m"), m.end("m")
            if any(s < te and e > ts for ts, te in taken):
                continue
            if kind == "power" and re.search(r"(?:as the case|as|which|that|whom|who|whatever|wherever|what|so far as|"
                                             r"there) (?:[\w-]+ ){0,4}$", seg[max(0, s - 40):s]):
                continue        # "as may be", "which may be prescribed", "as the case may be": not a rule
            if kind == "power" and re.match(r"may be (?:prescribed|specified|determined|necessary|required|made|"
                                            r"provided|fixed|notified|agreed)", seg[s:]):
                continue
            if kind == "duty" and re.match(r"shall (?:be deemed|be construed|include|mean)", seg[s:]):
                continue
            if kind == "definition" and kind == "definition" and seg[s:e] in ("means", "includes") and \
                    not re.search(r"[”\"]\s*$", seg[max(0, s - 30):s].rstrip()):
                continue
            taken.append((s, e))
            found.append((s, e, kind, seg[s:e]))
    return sorted(found)


def actor_before(seg, s, kind, modal, lo=0):
    if kind in ("prohibition", "saving") and modal.startswith(("No ", "Nothing")):
        m = ACT_RE.search(modal)
        return canon(m.group(1)) if m else ""
    head = seg[max(lo, s - 160):s]
    head = re.split(r"[;:—]|, (?:but|and|or) |\band\b(?= (?:the|any|a) )", head)[-1]
    ms = list(ACT_RE.finditer(head))
    return canon(ms[-1].group(1)) if ms else ""


def actor_after(seg, e, actor):
    tail = re.split(r"[;:]", seg[e:e + 160])[0]
    for m in ACT_RE.finditer(tail):
        a = canon(m.group(1))
        if a != actor:
            return a
    return ""


units = []
for s in doc["sections"]:
    if ACT:
        if not s.get("repealed") and not s.get("omitted") and s.get("text"):
            units.append((doc["id"], str(s["num"]), s["text"], s.get("subs", [])))
        continue
    if not s["omitted"]:
        units.append(("coi", s["num"], s["text"], s.get("subs", [])))
for sch in ([] if ACT else doc["schedules"]):
    for it in sch.get("items") or []:
        if not it.get("omitted") and sch["num"] in (5, 6, 10):
            units.append(("coi-sch", f"{sch['num']}.{it['num']}", it["text"], it.get("subs", [])))

rules, lost = [], []
for d, key, text, subs in units:
    ut = clean(text)
    ub = ut.encode()
    segs = [(x["path"], clean(x["text"])) for x in subs if x.get("text")] or [("", ut)]
    for k, (path, seg) in enumerate(segs):
        at = ut.find(seg[:80])
        if at < 0:
            continue
        lead_children = []
        if seg.rstrip().endswith(("—", ":-", "–")):
            pre = path
            lead_children = [p for p, _ in segs[k + 1:] if p.startswith(pre) and p != pre and
                             re.fullmatch(re.escape(pre) + r"\([a-z0-9ivx]+\)", p)]
        prev_end = 0
        for s0, e0, kind, modal in find_rules(seg):
            actor = actor_before(seg, s0, kind, modal, prev_end)
            if "duty of" in modal:      # "it shall be the duty of every citizen": the one bound comes after
                actor = actor_after(seg, e0, "")
            lo = prev_end
            prev_end = e0
            # the quote: from the actor's start (or the modal) to the end of the modal phrase
            qs = s0
            if actor and kind not in ("saving",) and not modal.startswith("No "):
                base = max(lo, s0 - 160)
                ms = [m for m in ACT_RE.finditer(seg[base:s0]) if canon(m.group(1)) == actor]
                if ms:
                    qs = base + ms[-1].start()
                    # keep "The"/"the"/"Every" before the actor
                    w = re.search(r"(?:The|the|Every|every|All|all|Each|each|any|Any|a|A) $", seg[max(0, qs - 6):qs])
                    if w:
                        qs -= len(w.group(0))
            quote = seg[qs:e0]
            if len(quote) > 160:
                qs, quote = s0, seg[s0:e0]
            target = actor_after(seg, e0, actor)
            pos = ub.find(quote.encode(), len(ut[:at].encode()) + len(seg[:qs].encode()) - 8)
            if pos < 0:
                pos = ub.find(quote.encode(), len(ut[:at].encode()))
            if pos < 0:
                lost.append((key, path, quote))
                continue
            n = len(lead_children) if lead_children and e0 > len(seg) - 60 else 1
            rules.append({"doc": d, "unit": key, "path": path, "pos": pos, "quote": quote, "modal": modal,
                          "kind": kind, "actor": actor, "target": target, "items": max(1, n),
                          "under": lead_children if n > 1 else []})

count = collections.Counter()
for r in rules:
    count[r["kind"]] += r["items"]
by_actor = collections.Counter()
for r in rules:
    if r["kind"] == "power" and r["actor"]:
        by_actor[r["actor"]] += r["items"]
json.dump({"rules": rules, "count": count, "powers_by_actor": by_actor.most_common()}, open(out_path, "w"),
          indent=1, ensure_ascii=False)
print(f"{len(rules)} rule phrases, {sum(r['items'] for r in rules)} rules: {dict(count)}")
print("quotes not found:", len(lost), lost[:5])
print("powers:", by_actor.most_common(10))


# ---- Lean ----------------------------------------------------------------------------------------------------
import os


def ident(prefix, key):
    return prefix + re.sub(r"[^A-Za-z0-9]", "_", key)


CUR = [""]


def unit_name(d, key):
    if ACT:
        return ident(CUR[0] + "_s", key)        # each rule file holds the texts it needs
    if d == "coi":
        return ident("a", key)
    n, it = key.split(".", 1)
    return ident(f"s{n}_", it)


def lean_str(x):
    return '"' + x.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"'


def ctor(a):
    if not a:
        return "nobody"
    w = re.sub(r"[^A-Za-z ]", " ", a).split()
    return w[0].lower() + "".join(x[:1].upper() + x[1:] for x in w[1:])


actors = list({ctor(a): a for a in sorted({canon(a) for a in ACTORS})}.values())   # one constructor per name
KINDS = ["power", "duty", "prohibition", "right", "definition", "establishes", "saving"] + (["penalty"] if ACT else [])
FIXED = {"power": ["shall have the power", "shall have power", "shall have powers", "shall be empowered", "is empowered",
                   "may by law", "may by order", "may by rules", "may by regulations", "may"],
         "duty": ["it shall be the duty of", "shall be the duty of", "shall"],
         "prohibition": ["shall not", "may not"],
         "right": ["shall have the right", "shall have a right", "shall be entitled", "shall be free", "have the right",
                   "has the right", "right to"],
         "definition": ["shall be deemed", "shall be construed", "shall include", "shall mean", "means", "includes"],
         "establishes": ["There shall be", "there shall be", "shall consist of"],
         "saving": [],
         "penalty": ["shall be punished", "shall be punishable", "shall also be liable to fine", "shall be liable to fine",
                     "shall also be liable to", "shall be liable to"]}
L = "IndiaLaw/Constitution" if not ACT else f"IndiaLaw/Acts/Rules/{ACT}"
NS = "IndiaLaw.Constitution.Rules" if not ACT else f"IndiaLaw.Acts.Rules.{ACT}"
MOD = "IndiaLaw.Constitution" if not ACT else f"IndiaLaw.Acts.Rules.{ACT}"
os.makedirs(f"{L}/Rules", exist_ok=True)
with open(f"{L}/RuleKinds.lean", "w") as f:
    f.write("import IndiaLaw.Txt\n\n/-! What a rule of the Constitution is, as read by tools/rules.py: the words it was read "
            "from, the modal phrase, the kind, who it is addressed to and whom it acts on. Generated. -/\n"
            f"namespace {NS}\nopen IndiaLaw.Txt\n\n")
    f.write("inductive Kind where\n" + "".join(f"  | {k}\n" for k in KINDS) + "  deriving DecidableEq, Repr\n\n")
    f.write("inductive Actor where\n  | nobody\n" + "".join(f"  | {ctor(a)}\n" for a in actors) +
            "  deriving DecidableEq, Repr\n\n")
    f.write("structure Rule where\n  unit : T\n  pos : Nat\n  quote : T\n  modal : T\n  kind : Kind\n  actor : Actor\n"
            "  target : Actor\n  items : Nat\n\n")
    f.write("/-- The modal phrases each kind is read from (besides \"No … shall\" and \"Nothing in … shall\"). -/\n"
            "def phrases : Kind → List T\n" + "".join(
                f"  | .{k} => [{', '.join('txt!' + lean_str(x) for x in FIXED[k])}]\n" for k in KINDS) + "\n")
    f.write("""/-- The rule's words stand in the text at its offset, the quote ends with the modal phrase, and the modal
    phrase is one its kind is read from. -/
def Rule.ok (r : Rule) : Bool :=
  r.unit.has r.pos r.quote && r.modal.len ≤ r.quote.len && r.quote.has (r.quote.len - r.modal.len) r.modal &&
  ((phrases r.kind).contains r.modal ||
    (r.kind == .prohibition && r.modal.has 0 txt!"No " && r.modal.has (r.modal.len - 5) txt!"shall") ||
    (r.kind == .saving && r.modal.has 0 txt!"Nothing in " && r.modal.has (r.modal.len - 5) txt!"shall"))

def count (rs : List Rule) (k : Kind) : Nat := (rs.filter (·.kind == k)).foldl (· + ·.items) 0

def powersOf (rs : List Rule) (a : Actor) : Nat := (rs.filter (fun r => r.kind == .power && r.actor == a)).foldl (· + ·.items) 0

end IndiaLaw.Constitution.Rules
""".replace("end IndiaLaw.Constitution.Rules", f"end {NS}"))
CH = 250
texts = {}
for d, key, text, subs in units:
    texts[key] = clean(text)
parts = []
for k in range(0, len(rules), CH):
    nm = f"R{k // CH + 1}"
    parts.append(nm)
    with open(f"{L}/Rules/{nm}.lean", "w") as f:
        if ACT:
            f.write(f"import {MOD}.RuleKinds\n\nnamespace {NS}\nopen IndiaLaw.Txt\n\n")
            CUR[0] = nm
            for key in dict.fromkeys(r["unit"] for r in rules[k:k + CH]):
                f.write(f"def {unit_name(None, key)} : T := txt!{lean_str(texts[key])}\n")
            f.write("\n")
        else:
            f.write("import IndiaLaw.Constitution.RuleKinds\nimport IndiaLaw.Constitution.Text\n\n"
                    "namespace IndiaLaw.Constitution.Rules\nopen IndiaLaw.Txt IndiaLaw.Constitution.Text\n\n")
        f.write(f"def rules{nm} : List Rule := [\n")
        f.write(",\n".join(
            f"  ⟨{unit_name(r['doc'], r['unit'])}, {r['pos']}, txt!{lean_str(r['quote'])}, txt!{lean_str(r['modal'])}, "
            f".{r['kind']}, .{ctor(r['actor'])}, .{ctor(r['target'])}, {r['items']}⟩" for r in rules[k:k + CH]))
        f.write("]\n\n")
        f.write(f"theorem rules{nm}_ok : rules{nm}.all Rule.ok = true := by decide +kernel\n\n")
        f.write(f"end {NS}\n")
top = by_actor.most_common(6)
with open(f"{L}/Rules.lean", "w") as f:
    f.write("".join(f"import {MOD}.Rules.{p}\n" for p in parts))
    f.write(f"\n/-! The rules of {ACT or 'the Constitution'}, read by pattern (tools/rules.py). Every one is checked: its words stand "
            "in the text, and its kind follows from its modal phrase. The counts below are of these readings. -/\n"
            f"namespace {NS}\n\n")
    f.write(f"def all : List Rule := {' ++ '.join('rules' + p for p in parts)}\n\n")
    f.write(f"theorem rule_phrases : all.length = {len(rules)} := by decide +kernel\n\n")
    for kd in KINDS:
        f.write(f"theorem count_{kd} : count all .{kd} = {count[kd]} := by decide +kernel\n")
    f.write("\n")
    for a, n in top:
        f.write(f"theorem powers_{ctor(a)} : powersOf all .{ctor(a)} = {n} := by decide +kernel\n")
    both = sum(r["items"] for r in rules if r["actor"] and r["target"])
    f.write(f"\n/-- Rules that name both who acts and whom it acts on. -/\ntheorem both_sides : "
            f"((all.filter (fun r => r.actor != .nobody && r.target != .nobody)).foldl (· + ·.items) 0) = {both} := "
            f"by decide +kernel\n\nend {NS}\n")
print(f"Lean: {len(parts)} rule files; {both} rules name both sides")
