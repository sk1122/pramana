"""Generate the Lean modules for every central Act: an index per Act, and proofs about every reference read from them.

    python3 tools/gen_corpus_lean.py build/corpus:build/acts build/corpus-refs.json

IndiaLaw/Corpus/A/<Act>.lean     def index: each section's subdivision paths; theorem gaps: exactly the sections whose
                                 sub-sections skip or repeat a number
IndiaLaw/Corpus/R/<Act>.lean     the Act's references in two lists, `ok` (each proved to resolve) and `broken` (each
                                 proved not to resolve in the model), against the indexes of the Acts they cite
IndiaLaw/Corpus.lean             imports them all

Amending Acts (titles with "Amendment", "Amending", "Repealing") are indexed but their references are left out:
they cite the Acts they amend, by sections of those Acts. References into Acts outside the corpus are not proved.
"""
import json, re, shutil, sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ACTS = {}
for d in sys.argv[1].split(":"):
    for f in sorted(Path(d).glob("*.json")):
        a = json.load(open(f, encoding="utf-8"))
        ACTS[a["id"]] = a
REFS = json.load(open(sys.argv[2], encoding="utf-8"))
L = ROOT / "IndiaLaw" / "Corpus"
shutil.rmtree(L, ignore_errors=True)
AMENDING = {a for a, d in ACTS.items() if re.search(r"Amendment|Amending|Repealing", d["act"])}
CHUNK = 150


def lit(s):
    s = re.sub(r"\s+", " ", str(s or "")).strip()
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def mod(a):
    return "".join(p.capitalize() for p in re.split(r"[^a-zA-Z0-9]+", a) if p)


def write(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def top(p):
    m = re.fullmatch(r"\((\d+)\)", p)
    return int(m.group(1)) if m else None


summary = {"acts": 0, "sections": 0, "paths": 0, "gaps": 0, "ok": 0, "broken": 0, "broken_no_section": 0,
           "amending_skipped": 0, "by_act": {}}
for A, D in ACTS.items():
    M = mod(A)
    rows = []
    gaps = []
    for s in D["sections"]:
        paths = list(dict.fromkeys(x["path"] for x in s["subs"]))
        rows.append(f"    ({lit(s['num'])}, [{', '.join(lit(p) for p in paths)}])")
        ns = [top(p) for p in paths if top(p) is not None]
        if ns and ns != list(range(1, len(ns) + 1)):
            gaps.append(str(s["num"]))
    nblk = (len(rows) + 79) // 80
    blocks = "".join(f"def s{k + 1} : List (String × List String) := [\n" + ",\n".join(rows[80 * k:80 * k + 80]) + "]\n\n"
                     for k in range(nblk))
    summary["acts"] += 1
    summary["sections"] += len(rows)
    summary["paths"] += sum(len(s["subs"]) for s in D["sections"])
    summary["gaps"] += len(gaps)
    write(L / "A" / f"{M}.lean", f"""import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.{M}
open IndiaLaw.Corpus

{blocks}
/-- {D['act'].replace('-/', '- /')}: every section's subdivision paths. Source: {D.get('source', '')}. -/
def index : ActIndex := {{
  id := {lit(A)}, title := {lit(D['act'])},
  sections := {' ++ '.join(f's{k + 1}' for k in range(nblk)) or '[]'}}}

theorem section_count : index.sections.length = {len(rows)} := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [{', '.join(lit(g) for g in gaps)}] := by decide +kernel

end IndiaLaw.Corpus.A.{M}
""")
    summary["by_act"][A] = {"title": D["act"], "sections": len(rows), "gaps": gaps}

by_src = defaultdict(list)
for r in REFS:
    if r["kind"] in ("internal", "cross") and r["dst_act"] in ACTS and r["ok"] is not None:
        if r["src_act"] in AMENDING:
            summary["amending_skipped"] += 1
            continue
        by_src[r["src_act"]].append(r)

ref_mods = []
for A, rs in sorted(by_src.items()):
    M = mod(A)
    seen, ok, loose, broken = set(), [], [], []
    for r in rs:
        key = (str(r["src"]), r["src_path"], r["dst_act"], str(r["dst"]), r["dst_path"])
        if key in seen:
            continue
        seen.add(key)
        (broken if not r["ok"] else loose if r.get("how") else ok).append(r)
    dsts = sorted({r["dst_act"] for r in ok + loose + broken} | {A})

    def ref(r):
        return (f"⟨⟨{lit(A)}, {lit(r['src'])}, {lit(r['src_path'])}⟩, ⟨{lit(r['dst_act'])}, {lit(r['dst'])}, "
                f"{lit(r['dst_path'])}⟩, {lit(r['raw'][:200])}⟩")

    chunks = []
    for i in range(0, len(ok), CHUNK):
        k = i // CHUNK + 1
        chunks.append(f"""def ok{k} : List Ref := [
  {(","+chr(10)+"  ").join(ref(r) for r in ok[i:i + CHUNK])}]

theorem ok{k}_resolve : ok{k}.all (Ref.resolves ix) = true := by decide +kernel
""")
    # 4 chunks (600 references) per file, so that large Acts build on several cores
    part_mods = []
    for j in range(0, len(chunks), 4):
        pm = f"IndiaLaw.Corpus.R.{M}.P{j // 4 + 1}"
        write(L / "R" / M / f"P{j // 4 + 1}.lean", f"""import IndiaLaw.Corpus.R.{M}

namespace IndiaLaw.Corpus.R.{M}
open IndiaLaw.Corpus

""" + "\n".join(chunks[j:j + 4]) + f"""
end IndiaLaw.Corpus.R.{M}
""")
        part_mods.append(pm)
    parts = []
    if loose:
        parts.append(f"""/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  {(","+chr(10)+"  ").join(ref(r) for r in loose)}]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel
""")
    if broken:
        nosec = [r for r in broken if str(r["dst"]) not in {str(s["num"]) for s in ACTS[r["dst_act"]]["sections"]}]
        parts.append(f"""/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  {(","+chr(10)+"  ").join(ref(r) for r in broken)}]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = {len(nosec)} := by decide +kernel
""")
        summary["broken_no_section"] += len(nosec)
    summary["ok"] += len(ok)
    summary["loose"] = summary.get("loose", 0) + len(loose)
    summary["broken"] += len(broken)
    summary["by_act"][A].update(ok=len(ok), loose=len(loose), broken=len(broken))
    write(L / "R" / f"{M}.lean", "import IndiaLaw.CorpusKernel\n" + "".join(f"import IndiaLaw.Corpus.A.{mod(d)}\n" for d in dsts)
          + f"""
namespace IndiaLaw.Corpus.R.{M}
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [{', '.join(f'IndiaLaw.Corpus.A.{mod(d)}.index' for d in dsts)}]

""" + "\n".join(parts) + f"""
end IndiaLaw.Corpus.R.{M}
""")
    ref_mods += [f"IndiaLaw.Corpus.R.{M}"] + part_mods

write(ROOT / "IndiaLaw" / "Corpus.lean", "".join(f"import IndiaLaw.Corpus.A.{mod(a)}\n" for a in ACTS)
      + "".join(f"import {m}\n" for m in ref_mods))
json.dump(summary, open(ROOT / "build" / "corpus-summary.json", "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print(f"{summary['acts']} Acts, {summary['sections']} sections, {summary['gaps']} sections with numbering gaps; "
      f"{summary['ok']} references proved to resolve ({summary.get('loose', 0)} more under a looser reading), {summary['broken']} unresolved in the model, unverified "
      f"({summary['broken_no_section']} cite a section the model lacks); {summary['amending_skipped']} in amending Acts left out")
