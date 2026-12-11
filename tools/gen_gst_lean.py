#!/usr/bin/env python3
"""Generate data-only Lean for the GST law from build/gst-acts.json and build/gst-notifications.json.

    python3 tools/gen_gst_lean.py

IndiaLaw/Gst/A/<Doc>.lean     def index: each section's (or rule's) subdivision paths, as IndiaLaw.Corpus.ActIndex;
                              def amendments: the portal's amendment footnotes (section, action, instrument, w.e.f.)
IndiaLaw/Gst/Refs.lean        references read from the Acts (tools/refs.py) and the Rules (tools/parse_gst.py):
                              `ok` proved to resolve; `unresolved` proved not to resolve in the model (to check)
IndiaLaw/Gst/Notifications.lean  notifications as numbers: key, date, amends, rescinds; theorems that keys are unique,
                              that every amended/rescinded notification in `edges` is in the data and dated no later,
                              and that every empowering provision in `empOk` exists in the Acts/Rules
IndiaLaw/Gst.lean             imports them all. NOT imported by IndiaLaw.lean: add `import IndiaLaw.Gst` there to build.

Everything is decided by the kernel (`decide +kernel`) on section numbers, paths and natural numbers only.
"""
import json
import re
import shutil
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "IndiaLaw" / "Gst"
D = json.load(open(ROOT / "build" / "gst-acts.json", encoding="utf-8"))
N = json.load(open(ROOT / "build" / "gst-notifications.json", encoding="utf-8")) \
    if (ROOT / "build" / "gst-notifications.json").exists() else []
CHUNK = 150
TYPE = {"Central Tax": 1, "Central Tax (Rate)": 2, "Integrated Tax": 3, "Integrated Tax (Rate)": 4,
        "Union Territory Tax": 5, "Union Territory Tax (Rate)": 6, "Compensation Cess": 7, "Compensation Cess (Rate)": 8}


def lit(s):
    s = re.sub(r"\s+", " ", str(s if s is not None else "")).strip()
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def mod(a):
    return a.capitalize()


def write(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def datenum(d):
    m = re.match(r"(\d{4})-(\d{2})-(\d{2})", d or "")
    return int(m.group(1) + m.group(2) + m.group(3)) if m else 0


def key(nid):
    m = re.match(r"(\d+)/(\d{4})-(.+)$", nid or "")
    if not m or m.group(3) not in TYPE:
        return None
    return TYPE[m.group(3)] * 10 ** 7 + int(m.group(2)) * 1000 + int(m.group(1))


def paths_of(s):
    """Each subdivision path as printed, and without a trailing #n (refs.py's form for a repeated label)."""
    out = []
    for x in s["subs"]:
        out += [x["path"], re.sub(r"#\d+$", "", x["path"])]
    return list(dict.fromkeys(out))


shutil.rmtree(OUT, ignore_errors=True)
docs = {}
for aid, a in D["acts"].items():
    docs[aid] = (a["act"], [(str(s["num"]), paths_of(s),
                             s.get("footnotes", [])) for s in a["sections"]], a.get("source", ""))
for rid, r in D["rules"].items():
    docs[rid] = (r["title"], [(str(s["num"]), paths_of(s),
                               s.get("footnotes", [])) for s in r["rules"]], "taxinformation.cbic.gov.in")

mods = []
for did, (title, secs, src) in docs.items():
    M = mod(did)
    rows = [f"    ({lit(n)}, [{', '.join(lit(p) for p in ps)}])" for n, ps, _ in secs]
    nblk = max(1, (len(rows) + 79) // 80)
    blocks = "".join(f"def s{k + 1} : List (String × List String) := [\n" + ",\n".join(rows[80 * k:80 * k + 80]) + "]\n\n"
                     for k in range(nblk))
    am = []
    for n, _, fns in secs:
        for f in fns:
            if f.get("action") and f["action"] != "Enforced":
                by = (f.get("by") or {}).get("instrument") or ""
                am.append(f"    ⟨{lit(n)}, {lit(f['action'])}, {lit(by)}, {datenum(f.get('wef'))}⟩")
    write(OUT / "A" / f"{M}.lean", f"""import IndiaLaw.CorpusKernel

namespace IndiaLaw.Gst.A.{M}
open IndiaLaw.Corpus

{blocks}/-- {title.replace('-/', '- /')}: every {'rule' if did.endswith('r') else 'section'}'s subdivision paths, read from
    the portal's HTML (taxinformation.cbic.gov.in). Source: {src}. -/
def index : ActIndex := {{
  id := {lit(did)}, title := {lit(title)},
  sections := {' ++ '.join(f's{k + 1}' for k in range(nblk))}}}

theorem section_count : index.sections.length = {len(rows)} := by decide +kernel

/-- An amendment footnote on the portal: the unit it sits in, what was done, by which instrument, and from when
    (yyyymmdd; 0 where the footnote gives no date). -/
structure Amendment where
  sec : String
  action : String
  by_ : String
  wef : Nat
  deriving Repr

def amendments : List Amendment := [
{(","+chr(10)).join(am)}]

/-- Every amendment footnote sits in a unit of the index. -/
theorem amendments_placed : amendments.all (fun a => index.has a.sec) = true := by decide +kernel

end IndiaLaw.Gst.A.{M}
""")
    mods.append(f"IndiaLaw.Gst.A.{M}")

ix = "def ix : Index := [" + ", ".join(f"IndiaLaw.Gst.A.{mod(d)}.index" for d in docs) + "]"
imports = "import IndiaLaw.CorpusKernel\n" + "".join(f"import IndiaLaw.Gst.A.{mod(d)}\n" for d in docs)


def ref(sa, ss, sp, da, ds, dp, raw):
    return f"⟨⟨{lit(sa)}, {lit(ss)}, {lit(sp)}⟩, ⟨{lit(da)}, {lit(ds)}, {lit(dp)}⟩, {lit((raw or '')[:160])}⟩"


refs, seen = [], set()
for r in D["act_refs"]:
    if r["kind"] in ("internal", "cross") and r["dst_act"] in docs and r["ok"] is not None:
        refs.append((r["src_act"], str(r["src"]), r["src_path"], r["dst_act"], str(r["dst"]), r["dst_path"], r["raw"], r["ok"]))
for r in D["rule_refs"]:
    if r["dst_doc"] in docs and r["ok"] is not None:
        refs.append((r["src_doc"], str(r["src"]), r["src_path"], r["dst_doc"], str(r["dst"]), r["dst_path"], r["raw"], r["ok"]))
ok, bad = [], []
for x in refs:
    k = x[:6]
    if k in seen:
        continue
    seen.add(k)
    (ok if x[7] else bad).append(x)
parts = []
for i in range(0, len(ok), CHUNK):
    k = i // CHUNK + 1
    parts.append(f"""def ok{k} : List Ref := [
  {(","+chr(10)+"  ").join(ref(*x[:7]) for x in ok[i:i + CHUNK])}]

theorem ok{k}_resolve : ok{k}.all (Ref.resolves ix) = true := by decide +kernel
""")
parts.append(f"""/-- References that do not resolve in this model. NOT findings: the model is read from the portal's HTML, and the
    reader misses context. Each is to be checked against the Gazette text before anything is said about the law. -/
def unresolved : List Ref := [
  {(","+chr(10)+"  ").join(ref(*x[:7]) for x in bad)}]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

theorem counts : ({' + '.join(f'ok{k + 1}.length' for k in range((len(ok) + CHUNK - 1) // CHUNK)) or '0'}, unresolved.length) = ({len(ok)}, {len(bad)}) := by decide +kernel
""")
write(OUT / "Refs.lean", imports + """
namespace IndiaLaw.Gst.Refs
open IndiaLaw.Corpus

/-- The GST Acts and Rules. -/
""" + ix + "\n\n" + "\n".join(parts) + "\nend IndiaLaw.Gst.Refs\n")
mods.append("IndiaLaw.Gst.Refs")

# ---------------------------------------------------------------- notifications
recs = {}
for n in N:
    k = key(n["id"])
    if k is None or k in recs:
        continue
    recs[k] = n
keys = sorted(recs)
dates = {k: datenum(recs[k]["date"]) for k in keys}
edges, unknown, later = [], [], []
for k in keys:
    n = recs[k]
    for kind, lst in ((0, n["amends"]), (1, n["rescinds"] + n["supersedes"])):
        for t in lst:
            tk = key(t)
            if tk is None:
                continue
            if tk not in recs:
                unknown.append((k, tk, kind))
            elif dates[tk] > dates[k] and dates[k]:
                later.append((k, tk, kind))
            else:
                edges.append((k, tk, kind))
emp_ok, emp_bad = [], []
for k in keys:
    for e in recs[k]["empowering"]:
        if e["doc"] in docs and e["ok"] is not None:
            (emp_ok if e["ok"] else emp_bad).append((recs[k]["id"], e["doc"], e["num"], e["path"], e["raw"]))
emp_ok = list(dict.fromkeys(emp_ok))
emp_bad = list(dict.fromkeys(emp_bad))

nrows = [f"  ⟨{k}, {dates[k]}⟩" for k in keys]
nblocks = []
for i in range(0, len(nrows), 400):
    nblocks.append(f"def n{i // 400 + 1} : List Notif := [\n" + ",\n".join(nrows[i:i + 400]) + "]\n")
eparts = []
for i in range(0, len(edges), CHUNK):
    j = i // CHUNK + 1
    eparts.append(f"""def edges{j} : List Edge := [{', '.join(f'⟨{a}, {b}, {c}⟩' for a, b, c in edges[i:i + CHUNK])}]

theorem edges{j}_known : edges{j}.all (fun e => keys.contains e.dst) = true := by decide +kernel
theorem edges{j}_dated : edges{j}.all (fun e => dateOf e.dst ≤ dateOf e.src) = true := by decide +kernel
""")
empparts = []
for i in range(0, len(emp_ok), CHUNK):
    j = i // CHUNK + 1
    empparts.append(f"""def empOk{j} : List Ref := [
  {(","+chr(10)+"  ").join(ref('notification', a, '', b, c, d, e) for a, b, c, d, e in emp_ok[i:i + CHUNK])}]

theorem empOk{j}_exist : empOk{j}.all (Ref.resolves IndiaLaw.Gst.Refs.ix) = true := by decide +kernel
""")
write(OUT / "Notifications.lean", f"""import IndiaLaw.Gst.Refs

/-!
  GST notifications from taxinformation.cbic.gov.in, as numbers. Generated by tools/gen_gst_lean.py from
  build/gst-notifications.json; the words are in that file and in sources/gst/notifications/.

  A notification's key is type * 10^7 + year * 1000 + number, the type being 1 Central Tax, 2 Central Tax (Rate),
  3 Integrated Tax, 4 Integrated Tax (Rate), 5 Union Territory Tax, 6 Union Territory Tax (Rate), 7 Compensation Cess,
  8 Compensation Cess (Rate). Dates are yyyymmdd. So 1/2017-Central Tax (Rate) is 20172001.
-/
namespace IndiaLaw.Gst.Notifications
open IndiaLaw.Corpus

structure Notif where
  key : Nat
  date : Nat
  deriving Repr

/-- kind 0: amends; kind 1: rescinds or supersedes. -/
structure Edge where
  src : Nat
  dst : Nat
  kind : Nat
  deriving Repr

{chr(10).join(nblocks)}
def all : List Notif := {' ++ '.join(f'n{i + 1}' for i in range(len(nblocks))) or '[]'}

def keys : List Nat := all.map (·.key)

def dateOf (k : Nat) : Nat := ((all.find? (·.key == k)).map (·.date)).getD 0

def increasing : List Nat → Bool
  | a :: b :: t => a < b && increasing (b :: t)
  | _ => true

/-- Keys run strictly upwards, so no notification is listed twice. -/
theorem keys_unique : increasing keys = true := by decide +kernel

theorem count : all.length = {len(keys)} := by decide +kernel

{chr(10).join(eparts)}
/-- Notifications amended or rescinded, by number, that are not among those downloaded (to check: a reading error,
    a notification outside the portal's lists, or one of another series). -/
def unknownTargets : List Edge := [{', '.join(f'⟨{a}, {b}, {c}⟩' for a, b, c in unknown)}]

theorem unknownTargets_absent : unknownTargets.all (fun e => !keys.contains e.dst) = true := by decide +kernel

/-- Edges whose target is dated after the notification that amends it (to check: almost always a misread number). -/
def laterTargets : List Edge := [{', '.join(f'⟨{a}, {b}, {c}⟩' for a, b, c in later)}]

theorem laterTargets_later : laterTargets.all (fun e => dateOf e.src < dateOf e.dst) = true := by decide +kernel

{chr(10).join(empparts)}
/-- Empowering provisions cited by notifications that do not resolve in this model (to check against the Gazette). -/
def empUnresolved : List Ref := [
  {(","+chr(10)+"  ").join(ref('notification', a, '', b, c, d, e) for a, b, c, d, e in emp_bad)}]

theorem empUnresolved_absent : empUnresolved.all (fun r => !r.resolves IndiaLaw.Gst.Refs.ix) = true := by decide +kernel

end IndiaLaw.Gst.Notifications
""")
mods.append("IndiaLaw.Gst.Notifications")
write(ROOT / "IndiaLaw" / "Gst.lean", "".join(f"import {m}\n" for m in mods))
print(f"{len(docs)} documents; {len(ok)} references resolve, {len(bad)} unresolved; {len(keys)} notifications, "
      f"{len(edges)} edges ({len(unknown)} to unknown, {len(later)} to later-dated); empowering {len(emp_ok)} ok, "
      f"{len(emp_bad)} unresolved")
