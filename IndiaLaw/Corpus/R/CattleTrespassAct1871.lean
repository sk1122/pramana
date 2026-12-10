import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.CattleTrespassAct1871

namespace IndiaLaw.Corpus.R.CattleTrespassAct1871
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.CattleTrespassAct1871.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"cattle-trespass-act-1871", "12B", "(1)(i)(a)"⟩, ⟨"cattle-trespass-act-1871", "12B", "(ii)"⟩, "clause (ii)"⟩,
  ⟨⟨"cattle-trespass-act-1871", "26", "(3)(c)"⟩, ⟨"cattle-trespass-act-1871", "26", "(4)"⟩, "sub-section (4) of that section"⟩,
  ⟨⟨"cattle-trespass-act-1871", "32", "(2)"⟩, ⟨"cattle-trespass-act-1871", "12A", ""⟩, "section 12A"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.CattleTrespassAct1871
