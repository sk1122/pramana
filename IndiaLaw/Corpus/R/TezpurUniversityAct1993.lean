import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.TezpurUniversityAct1993
import IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956

namespace IndiaLaw.Corpus.R.TezpurUniversityAct1993
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.TezpurUniversityAct1993.index, IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"tezpur-university-act-1993", "44", "(5)(i)"⟩, ⟨"tezpur-university-act-1993", "44", "(iv)"⟩, "sub-clause (iv)"⟩,
  ⟨⟨"tezpur-university-act-1993", "44", "(4)"⟩, ⟨"tezpur-university-act-1993", "44", "(a)"⟩, "sub-clause (a)"⟩,
  ⟨⟨"tezpur-university-act-1993", "45", "(7)(i)"⟩, ⟨"tezpur-university-act-1993", "45", "(ii)"⟩, "sub-clause (ii)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.TezpurUniversityAct1993
