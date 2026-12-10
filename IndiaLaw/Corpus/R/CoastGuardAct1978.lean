import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CoastGuardAct1978

namespace IndiaLaw.Corpus.R.CoastGuardAct1978
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CoastGuardAct1978.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"coast-guard-act-1978", "91", "(a)"⟩, ⟨"coast-guard-act-1978", "88", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"coast-guard-act-1978", "91", "(a)"⟩, ⟨"coast-guard-act-1978", "88", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"coast-guard-act-1978", "115", "(2)(a)"⟩, ⟨"coast-guard-act-1978", "115", "(3)(b)"⟩, "clause (b) or clause (c)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"coast-guard-act-1978", "13", "(1)(a)"⟩, ⟨"coast-guard-act-1978", "13", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"coast-guard-act-1978", "19", "(a)"⟩, ⟨"coast-guard-act-1978", "19", "(c)"⟩, "clauses (c) and (d)"⟩,
  ⟨⟨"coast-guard-act-1978", "19", "(a)"⟩, ⟨"coast-guard-act-1978", "19", "(d)"⟩, "clauses (c) and (d)"⟩,
  ⟨⟨"coast-guard-act-1978", "34", "(a)"⟩, ⟨"coast-guard-act-1978", "34", "(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"coast-guard-act-1978", "34", "(a)"⟩, ⟨"coast-guard-act-1978", "34", "(c)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"coast-guard-act-1978", "91", "(a)"⟩, ⟨"coast-guard-act-1978", "89", "(b)"⟩, "clause (b) of section 89"⟩,
  ⟨⟨"coast-guard-act-1978", "115", "(2)(a)"⟩, ⟨"coast-guard-act-1978", "115", "(c)"⟩, "clause (b) or clause (c)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CoastGuardAct1978
