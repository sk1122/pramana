"""Generate the Lean modules for citations of the repealed codes (from build/stale/concordance.json).

    python3 tools/gen_stale_lean.py

  IndiaLaw/Stale/Concordance.lean  the concordance, the old codes' section lists, the chapter concordance; theorems
                                   that every successor named exists in the new code
  IndiaLaw/Stale/Cites<N>.lean     citations in central Acts, about 100 a module; theorems that each cited section
                                   existed in its code, that each citation is live or dead, and which are dead
  IndiaLaw/Stale.lean              the dead citations as faults, and the counts
"""
import json, re, shutil
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
D = json.load(open(ROOT / "build/stale/concordance.json", encoding="utf-8"))
L = ROOT / "IndiaLaw"
shutil.rmtree(L / "Stale", ignore_errors=True)
CHUNK = 100


def lit(s):
    return '"' + re.sub(r"\s+", " ", str(s or "")).strip().replace("\\", "\\\\").replace('"', '\\"') + '"'


def split(u):
    m = re.match(r"^(\d+[A-Z]*)(.*)$", u)
    return m.group(1), m.group(2)


def write(p, t):
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(t, encoding="utf-8")


def succ(r):
    if r["new_act"]:
        return f".at {{ act := {lit(r['new_act'])}, sec := {r['new_sec']}, path := {lit(r['new_path'])} }}"
    return ".repealedBefore" if r["relation"] == "repealed" else ".dropped"


old = {a: [s["num"] for s in json.load(open(ROOT / f"build/old/{a}.json", encoding="utf-8"))["sections"]]
       for a in ("ipc", "crpc", "iea")}
rows = []
for r in D["concordance"]:
    s, p = split(r["old"])
    why = r["basis"] + (f"; {r['relation']}" if r["relation"] != "same" else "") + (f"; {r['note']}" if r["note"] else "")
    rows.append(f"  -- {r['code']} {r['old']}: {why}\n"
                f"  ⟨{{ code := {lit(r['code'])}, sec := {lit(s)}, path := {lit(p)} }}, {succ(r)}⟩")
newch = {a: [c["num"] for c in json.load(open(ROOT / f"build/acts/{a}.json", encoding="utf-8"))["chapters"]]
         for a in ("bns", "bnss", "bsa")}
chap = ",\n".join(f"  ({lit(c['code'])}, {lit(c['old'])}, {lit(c['new_act'])}, {lit(c['new_chapter'])})"
                  for c in D["chapters"])
write(L / "Stale/Concordance.lean", f"""import IndiaLaw.Index

/-!
# Concordance: repealed codes to the codes of 2023

Rows marked `reading` were checked by reading both texts (data/concordance/checked.tsv). Rows marked `text-match`
are the clear winners of a TF-IDF comparison of the old section with every section and subdivision of the new code
(tools/concord.py): score at least 0.6 and at least 0.2 ahead of any other section. Old texts: India Code
consolidations of the three codes, with the IPC's 2013-2018 sections from an unofficial 2021 consolidation.
-/

namespace IndiaLaw.Stale
open IndiaLaw

def concordance : List Concord := [
{",\n".join(rows)}]

/-- The sections each repealed code had (repealed ones included), as parsed from India Code. -/
def oldIndex : OldIndex := [
{",\n".join(f"  ({lit(a)}, [{', '.join(lit(n) for n in ns)}])" for a, ns in old.items())}]

/-- Every successor the concordance names exists in the new code. -/
theorem successors_exist : concordance.all (·.succ.exists IndiaLaw.index) = true := by decide +kernel

/-- Every old provision in the concordance existed in its code. -/
theorem olds_known : concordance.all (fun r => oldIndex.has r.old) = true := by decide +kernel

/-- (code, old chapter, new code, new chapter), for the chapters other Acts cite. -/
def chapterConcordance : List (String × String × String × String) := [
{chap}]

def newChapters : List (String × List String) := [
{",\n".join(f"  ({lit(a)}, [{', '.join(lit(c) for c in cs)}])" for a, cs in newch.items())}]

theorem chapters_exist : chapterConcordance.all (fun c =>
    match newChapters.find? (·.1 == c.2.2.1) with
    | some (_, cs) => cs.contains c.2.2.2
    | none => false) = true := by decide +kernel

end IndiaLaw.Stale
""")

# one OldCite per cited section, central text only
units = []
for c in D["citations"]:
    if c["state_amendment"]:
        continue
    for u in c["units"]:
        if u["outcome"] in ("live", "dead", "unknown", "unmatched") and not u["unit"].startswith("Chapter"):
            s, p = split(u["unit"])
            units.append((c["src_act"], c["src"], c["code"], s, p, u["outcome"], c["raw"]))
mods = []
for k in range(0, len(units), CHUNK):
    allp = units[k:k + CHUNK]
    n = k // CHUNK + 1
    part = [u for u in allp if u[5] in ("live", "dead")]
    unread = [u for u in allp if u[5] not in ("live", "dead")]
    dead = [u for u in part if u[5] == "dead"]
    row = lambda u: f"  ⟨{lit(u[0])}, {lit(u[1])}, {{ code := {lit(u[2])}, sec := {lit(u[3])}, path := {lit(u[4])} }}⟩"
    body = ",\n".join(row(u) for u in part)
    ubody = ",\n".join(row(u) for u in unread)
    dl = ", ".join(f"({lit(a)}, {lit(s)}, {lit(c)}, {lit(o)})" for a, s, c, o, *_ in dead)
    write(L / f"Stale/Cites{n}.lean", f"""import IndiaLaw.Stale.Concordance

/-! Citations of the repealed codes in central Acts, part {n}: {allp[0][0]} s.{allp[0][1]} to {allp[-1][0]} s.{allp[-1][1]}.
Source: the official India Code text of each Act (build/corpus-official). -/

namespace IndiaLaw.Stale.Cites{n}
open IndiaLaw IndiaLaw.Stale

def cites : List OldCite := [
{body}]

/-- Citations whose cited section has no successor read yet (no row in the concordance, no clear text match):
not counted as live or dead. -/
def unread : List OldCite := [
{ubody}]

/-- Each cited section existed in its code. -/
theorem known : cites.all (fun c => oldIndex.has c.old) = true := by decide +kernel

/-- Each citation is live (its successor exists in the new code) or dead (no successor). -/
theorem classified : cites.all (fun c => c.live IndiaLaw.index concordance || c.dead concordance) = true := by
  decide +kernel

/-- The dead citations in this part: (Act, section, code, cited section). -/
theorem dead : (cites.filter (OldCite.dead concordance)).map (fun c => (c.src, c.srcSec, c.old.code, c.old.sec)) =
    [{dl}] := by decide +kernel

theorem live_count : (cites.filter (OldCite.live IndiaLaw.index concordance)).length = {len(part) - len(dead)} := by
  decide +kernel

/-- The unread citations are indeed neither live nor dead under the concordance. -/
theorem unread_open : unread.all (fun c => !(c.live IndiaLaw.index concordance || c.dead concordance)) = true := by
  decide +kernel

end IndiaLaw.Stale.Cites{n}
""")
    mods.append(f"IndiaLaw.Stale.Cites{n}")

cen = [c for c in D["citations"] if not c["state_amendment"]]
cnt = Counter(u["outcome"] for c in cen for u in c["units"] if not u["unit"].startswith("Chapter"))
nch = sum(1 for c in cen for u in c["units"] if u["unit"].startswith("Chapter"))
deadc = [(c, u) for c in cen for u in c["units"] if u["outcome"] == "dead"]
# reasons whose words Lean proves (IndiaLaw.Stale.NoSuccessor, by tools/gen_nosucc_lean.py): (pattern in the reason, theorems, basis)
PROOF = [("Metropolitan", "bnss_Metropolitan, bnss_metropolitan", "proved"), ("weights", "bnss_weights", "proved"),
         ("Prevention of Corruption Act, 1988", "ipc_161_165A_repealed, ipc_161_by_1988", "proved"),
         ("sedition", "bns_disaffection, bns_hatred_or_contempt", "proved"),
         ("attempting suicide", "bns_commit_suicide, bns_compel_or_restrain_any_public_servant", "reading")]


def why(u):
    r = u["row"]["note"] or u["row"]["relation"]
    for pat, thms, basis in PROOF:
        if pat in r:
            return r + f" (words proved in IndiaLaw.Stale.NoSuccessor: {thms})", basis
    return r, "reading"
faults = ",\n".join(
    f"  {{ family := .outdated, kind := {lit('cites a provision with no successor: ' + c['src_act'] + ' s.' + c['src'])}, "
    f"loc := {{ act := {lit(c['src_act'])}, sec := {int(re.match(r'\d+', c['src']).group())} }}, "
    f"words := {lit(c['raw'])}, reason := {lit(why(u)[0])}, basis := .{why(u)[1]} }}"
    for c, u in deadc)
write(L / "Stale.lean", "import IndiaLaw.Stale.Concordance\nimport IndiaLaw.Stale.NoSuccessor\n" + "".join(f"import {m}\n" for m in mods) + f"""
/-!
# Citations of the repealed criminal codes in other central Acts

{len(cen)} citations in the central text of {len({c['src_act'] for c in cen})} Acts (state amendments left out):
{cnt['live']} cited sections with a successor that exists, {cnt['dead']} with none, {nch} cited chapters (all with a
successor), {cnt['act']} citations of a whole code, {cnt['old1898']} of the Code of Criminal Procedure, 1898 (not mapped). Each part's theorems prove which are
live and which are dead, given the concordance. Whether a provision has a successor is a reading
(data/concordance/checked.tsv); for the dead ones, the words each reason rests on are proved in IndiaLaw.Stale.NoSuccessor.
-/

namespace IndiaLaw.Stale
open IndiaLaw

def staleFaults : List Fault := [
{faults}]

end IndiaLaw.Stale
""")
print(f"{len(D['concordance'])} concordance rows, {len(units)} cited sections in {len(mods)} modules; outcomes {dict(cnt)}")
