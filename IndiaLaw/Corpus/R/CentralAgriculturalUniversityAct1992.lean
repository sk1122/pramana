import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralAgriculturalUniversityAct1992

namespace IndiaLaw.Corpus.R.CentralAgriculturalUniversityAct1992
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralAgriculturalUniversityAct1992.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"central-agricultural-university-act-1992", "24", ""⟩, ⟨"central-agricultural-university-act-1992", "16", "(7)"⟩, "clause (7) of section 16"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "43", "(5)(i)"⟩, ⟨"central-agricultural-university-act-1992", "43", "(iv)"⟩, "sub-clause (iv)"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "43", "(4)"⟩, ⟨"central-agricultural-university-act-1992", "43", "(a)"⟩, "sub-clause (a)"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "43", "(7)(i)"⟩, ⟨"central-agricultural-university-act-1992", "43", "(ii)"⟩, "sub-clause (ii)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CentralAgriculturalUniversityAct1992
