import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IndianMaritimeUniversityAct2008
import IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956

namespace IndiaLaw.Corpus.R.IndianMaritimeUniversityAct2008
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IndianMaritimeUniversityAct2008.index, IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"indian-maritime-university-act-2008", "50", "(5)(i)"⟩, ⟨"indian-maritime-university-act-2008", "50", "(iv)"⟩, "sub-clause (iv)"⟩,
  ⟨⟨"indian-maritime-university-act-2008", "50", "(2)"⟩, ⟨"indian-maritime-university-act-2008", "50", "(b)"⟩, "sub-clause (b)"⟩,
  ⟨⟨"indian-maritime-university-act-2008", "50", "(4)"⟩, ⟨"indian-maritime-university-act-2008", "50", "(a)"⟩, "sub-clause (a)"⟩,
  ⟨⟨"indian-maritime-university-act-2008", "61", "(7)(i)"⟩, ⟨"indian-maritime-university-act-2008", "61", "(ii)"⟩, "sub-clause (ii)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.IndianMaritimeUniversityAct2008
