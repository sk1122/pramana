"""Generate the Lean package IndiaLaw/ from build/acts/*.json, build/refs.json, build/faults.json and data/readings/.

    python3 tools/gen_lean.py

Layout, built for parallel checking (lake builds independent modules on all cores) and for keeping long text out of
the kernel's way:

  IndiaLaw/<Act>/Index.lean        section numbers and subdivision paths only: what every proof looks at
  IndiaLaw/<Act>/Text/Ch<N>.lean   the words, per chapter; imported only by quote checks
  IndiaLaw/<Act>/Refs/Ch<N>.lean   the references made in one chapter, and the theorem that each resolves
  IndiaLaw/<Act>.lean              the Act: structure theorems (numbering, unbroken sub-sections)
  IndiaLaw/Index.lean              every modelled Act's index, the target of every reference
  IndiaLaw/Faults.lean             faults found by fixed checks; the ones a theorem settles are proved there
  IndiaLaw/Reading/<name>.lean     a reading (rules, aggravations, faults) and the theorems about it
"""
import json, re, shutil
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ACTS = {}
for f in sorted((ROOT / "build/acts").glob("*.json")):
    a = json.load(open(f, encoding="utf-8"))
    ACTS[a["id"]] = a
REFS = json.load(open(ROOT / "build/refs.json", encoding="utf-8"))
FAULTS = json.load(open(ROOT / "build/faults.json", encoding="utf-8"))
L = ROOT / "IndiaLaw"
for sub in ACTS:
    shutil.rmtree(L / sub.capitalize(), ignore_errors=True)
shutil.rmtree(L / "Reading", ignore_errors=True)


def lit(s, keep_edges=False):
    s = str(s or "")
    if not keep_edges:
        s = re.sub(r"\s+", " ", s).strip()
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def mod(a):
    return a.capitalize()


def ch_sort(c):
    R = {"I": 1, "V": 5, "X": 10, "L": 50}
    v = [R[ch] for ch in c]
    return sum(-x if i + 1 < len(v) and x < v[i + 1] else x for i, x in enumerate(v))


def write(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


modules = []
for A, D in ACTS.items():
    M = mod(A)
    ns = f"IndiaLaw.{M}"
    secs = ",\n".join(f"    ({s['num']}, [{', '.join(lit(x['path']) for x in s['subs'])}])" for s in D["sections"])
    write(L / M / "Index.lean", f"""import IndiaLaw.Kernel

namespace {ns}
open IndiaLaw

/-- {D['act']} (No. {D['act_no']}): every section's subdivision paths. Source: {D['source']}. -/
def index : ActIndex := {{
  id := {lit(A)}, title := {lit(D['act'])},
  sections := [
{secs}] }}

end {ns}
""")
    text_mods = []
    for ch in D["chapters"]:
        cs = [s for s in D["sections"] if s["chapter"] == ch["num"]]
        body = ",\n".join(
            f"  {{ num := {s['num']}, heading := {lit(s['heading'])}, subs := [\n" +
            ",\n".join(f"      ⟨{lit(x['path'])}, .{x['kind']}, {lit(x['text'])}⟩" for x in s["subs"]) + "] }"
            for s in cs)
        write(L / M / "Text" / f"Ch{ch['num']}.lean", f"""import IndiaLaw.Kernel

namespace {ns}.Text
open IndiaLaw

/-- Chapter {ch['num']}: {ch['title']} -/
def ch{ch['num']} : List SectionText := [
{body}]

end {ns}.Text
""")
        text_mods.append(f"{ns}.Text.Ch{ch['num']}")
    chap_of = {s["num"]: s["chapter"] for s in D["sections"]}
    by_ch = defaultdict(list)
    for r in REFS:
        if r["src_act"] == A and r["kind"] in ("internal", "cross") and r["ok"]:
            by_ch[chap_of[r["src"]]].append(r)
    ref_mods = []
    for ch, rs in sorted(by_ch.items(), key=lambda kv: ch_sort(kv[0])):
        lines = ",\n".join(
            f"  ⟨⟨{lit(A)}, {r['src']}, {lit(r['src_path'])}⟩, ⟨{lit(r['dst_act'])}, {r['dst']}, {lit(r['dst_path'])}⟩, "
            f"{lit(r['raw'])}⟩" for r in rs)
        notes = [r for r in rs if r.get("how")]
        note = "".join(f"\n    {r['src']}{r['src_path']} -> {r['dst_act']} {r['dst']}{r['dst_path']}: {r['how']}" for r in notes)
        write(L / M / "Refs" / f"Ch{ch}.lean", f"""import IndiaLaw.Index

namespace {ns}.Refs
open IndiaLaw

/-- The references made in chapter {ch} ({len(rs)}).{(' Resolved only by a looser reading:' + note) if notes else ''} -/
def ch{ch} : List Ref := [
{lines}]

theorem ch{ch}_resolve : ch{ch}.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end {ns}.Refs
""")
        ref_mods.append(f"{ns}.Refs.Ch{ch}")
    write(L / f"{M}.lean", "".join(f"import {m}\n" for m in [f"{ns}.Index"] + text_mods + ref_mods) + f"""
namespace {ns}
open IndiaLaw

/-- Sections run 1 to {len(D['sections'])} in order. -/
theorem numbered : index.numbered = true := by decide +kernel

theorem section_count : index.sections.length = {len(D['sections'])} := by decide +kernel

/-- In every section the top-level sub-sections (or definitions) run (1), (2), ... with none skipped or repeated. -/
theorem subsections_unbroken : index.subsectionsUnbroken = true := by decide +kernel

end {ns}
""")
    modules.append((A, M, ns))

write(L / "Index.lean", "".join(f"import IndiaLaw.{M}.Index\n" for _, M, _ in modules) + """
namespace IndiaLaw

/-- Every modelled Act. A reference can only be proved against Acts listed here. -/
def index : Index := [""" + ", ".join(f"{ns}.index" for _, _, ns in modules) + """]

end IndiaLaw
""")

fl, proved = [], []
for f in FAULTS:
    fl.append(f"  {{ family := .{f['family']}, kind := {lit(f['kind'])}, loc := ⟨{lit(f['act'])}, {f['sec']}, {lit(f['path'])}⟩,\n"
              f"    words := {lit(f['words'])},\n    reason := {lit(f['reason'])}, basis := .{f['basis']}, fix := {lit(f.get('fix', ''))} }}")
wrong = [r for r in REFS if r.get("how") == "wrong level word"]
for i, r in enumerate(wrong):
    m = re.match(r"^(\(\w+\))?(?:\(\w+\))(\(\w+\))$", r["dst_path"])
    literal = (m.group(1) or "") + m.group(2) if m else ""
    proved.append(f"""/-- As worded, "{r['raw'][:90]}" names {r['dst_act']} s.{r['dst']}{literal}, which does not exist;
    the provision meant, s.{r['dst']}{r['dst_path']}, does. -/
theorem wrong_level_{i} :
    (Loc.exists index ⟨{lit(r['dst_act'])}, {r['dst']}, {lit(literal)}⟩,
     Loc.exists index ⟨{lit(r['dst_act'])}, {r['dst']}, {lit(r['dst_path'])}⟩) = (false, true) := by decide +kernel
""")
write(L / "Faults.lean", f"""import IndiaLaw.Index

namespace IndiaLaw

/-- Faults found by fixed checks of the text (tools/check.py). -/
def mechanicalFaults : List Fault := [
{",\n".join(fl)}]

{chr(10).join(proved)}
end IndiaLaw
""")

reading_mods = []
for rf in sorted((ROOT / "data/readings").glob("*.json")):
    C = json.load(open(rf, encoding="utf-8"))
    A, ch = C["act"], C["chapter"]
    D = ACTS[A]
    name = f"{mod(A)}Ch{ch}"
    SEC = {s["num"]: s for s in D["sections"]}

    def place(sec, words):
        for x in SEC[sec]["subs"]:
            t = re.sub(r"\s+", " ", x["text"]).strip()
            k = t.find(words)
            if k >= 0:
                return x["path"], t[:k], t[k + len(words):]
        return None

    rules = []
    for o in C["offences"]:
        pun = (f"{{ death := {str(o.get('death', False)).lower()}, life := {str(o.get('life', False)).lower()}, "
               f"maxMonths := {o['max']}, minMonths := {o.get('min', 0)}, fineAlone := {str(o.get('fineAlone', False)).lower()} }}")
        pl = place(o["sec"], o["words"])
        rules.append(f"  {{ id := {lit(o['id'])}, loc := ⟨{lit(A)}, {o['sec']}, {lit(pl[0] if pl else o['path'])}⟩, kind := .penalty,\n"
                     f"    what := {lit(o['name'])},\n    punishment := some {pun},\n    quote := {lit(o['words'])} }}")
    aggs = [f"  {{ special := {lit(a[0])}, general := {lit(a[1])}, because := {lit(a[2])}, overlap := {str(len(a) > 3 and a[3]).lower()} }}"
            for a in C["aggravations"]]
    faults, fq = [], []
    for f in C["faults"]:
        faults.append(f"  {{ family := .{f['family']}, kind := {lit(f['kind'])}, loc := ⟨{lit(A)}, {f['sec']}, {lit(f['path'])}⟩,\n"
                      f"    words := {lit(f['words'])},\n    reason := {lit(f['reason'])},\n    basis := .reading, fix := {lit(f.get('fix', ''))} }}")
        pth, pre, post = place(f["sec"], f["words"])
        fq.append(f"  ({f['sec']}, {lit(pth)}, {lit(pre, True)}, {lit(f['words'])}, {lit(post, True)})")
    counts = [f"  ({c['sec']}, {lit(c['parent'])}, {c['n']})" for c in C.get("counts", [])]
    O = {o["id"]: o for o in C["offences"]}
    ceil = lambda o: 100000 if o.get("death") else 10000 if o.get("life") else o["max"]
    flo = lambda o: 0 if o.get("fineAlone") else o.get("min", 0)
    cb = [(a[0], a[1]) for a in C["aggravations"] if ceil(O[a[1]]) > ceil(O[a[0]])]
    fb = [(a[0], a[1]) for a in C["aggravations"] if flo(O[a[1]]) > flo(O[a[0]])]
    pairs = lambda ps: "[" + ", ".join(f"({lit(a)}, {lit(b)})" for a, b in ps) + "]"
    TM = f"IndiaLaw.{mod(A)}.Text.Ch{ch}"
    write(L / "Reading" / f"{name}.lean", f"""import IndiaLaw.Index
import {TM}

/-!
# A reading of {D['act']}, Chapter {ch}

{C['about']}

The rules and aggravations are input. What is proved is what follows from them: which aggravated cases are punished
less heavily than the offence they aggravate, that every fault quotes its provision verbatim, and the counts the text
states of itself. Every rule's quote is checked word for word by tools/verify_quotes.py.
-/

namespace IndiaLaw.Reading.{name}
open IndiaLaw

def rules : List Rule := [
{",\n".join(rules)}]

def aggravations : List Aggravation := [
{",\n".join(aggs)}]

def faults : List Fault := [
{",\n".join(faults)}]

/-- Every rule sits on a provision that exists. -/
theorem rules_placed : rules.all (fun r => r.loc.exists IndiaLaw.index) = true := by decide +kernel

theorem punishments_wellFormed :
    rules.all (fun r => match r.punishment with | some p => p.wellFormed | none => true) = true := by decide +kernel

theorem aggravations_known : aggravations.all (Aggravation.known rules) = true := by decide +kernel

/-- Exactly these aggravated cases carry a lighter maximum than the offence they are a case of. -/
theorem ceiling_violations :
    (aggravations.filter (fun a => !a.ceilingOk rules)).map (fun a => (a.special, a.general)) = {pairs(cb)} := by
  decide +kernel

/-- Exactly these aggravated cases carry a lower minimum than the offence they are a case of. -/
theorem floor_violations :
    (aggravations.filter (fun a => !a.floorOk rules)).map (fun a => (a.special, a.general)) = {pairs(fb)} := by
  decide +kernel

/-- Where each fault's words sit: (section, subdivision, before, words, after). -/
def faultQuotes : List (Nat × String × String × String × String) := [
{",\n".join(fq)}]

theorem faultQuotes_match :
    faultQuotes.map (fun q => (q.1, q.2.1, q.2.2.2.1)) = faults.map (fun f => (f.loc.sec, f.loc.path, f.words)) := by
  decide +kernel

/-- Every fault quotes its provision verbatim. -/
theorem fault_quotes :
    faultQuotes.all (fun q => match {TM.rsplit('.', 1)[0]}.ch{ch}.find? (·.num == q.1) with
      | some s => s.quotes q.2.1 q.2.2.1 q.2.2.2.1 q.2.2.2.2
      | none => false) = true := by decide +kernel

/-- Counts the text states of its own structure ("the six ways hereinafter described"). -/
def counts : List (Nat × String × Nat) := [
{",\n".join(counts)}]

theorem counts_hold :
    counts.all (fun c => match (IndiaLaw.index.act? {lit(A)}).bind (·.paths? c.1) with
      | some ps => (ps.filter (isChildPath c.2.1)).length == c.2.2
      | none => false) = true := by decide +kernel

end IndiaLaw.Reading.{name}
""")
    reading_mods.append(f"IndiaLaw.Reading.{name}")

write(ROOT / "IndiaLaw.lean", "import IndiaLaw.Kernel\nimport IndiaLaw.Index\n" +
      "".join(f"import IndiaLaw.{M}\n" for _, M, _ in modules) + "import IndiaLaw.Faults\n" +
      "".join(f"import {m}\n" for m in reading_mods) +
      ("import IndiaLaw.Stale\n" if (ROOT / "build/stale/concordance.json").exists() else "") +
      ("import IndiaLaw.Corpus\n" if (ROOT / "build/corpus-refs.json").exists() else "") +
      "".join(f"import IndiaLaw.{m}\n" for m in ("Findings", "Constitution", "Acts.Fines", "Acts.Rules.Bns.Rules", "Acts.Rules.Bnss.Rules", "Acts.Rules.Bsa.Rules", "Acts.AllRules", "Bills.Checks", "Replay1950", "Cite", "Lang", "Charter", "BillExamples", "Cases.HalfSeats", "Cases.Custody", "Cases.UnexpiredTerm", "Cases.Limits1949", "Bills.Members", "Cases.Cess", "Cases.Powers", "EditorAgree") if (ROOT / "IndiaLaw" / (m.replace(".", "/") + ".lean")).exists()))
n_ref_mods = sum(1 for _ in L.glob("*/Refs/*.lean"))
print(f"{len(ACTS)} Acts, {n_ref_mods} reference modules, {len(reading_mods)} readings, "
      f"{len(FAULTS)} mechanical faults, {len(wrong)} proved wrong-level references -> {L}")
print("reading results:", {"ceiling": cb, "floor": fb})
