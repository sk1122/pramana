import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.MizoramUniversityAct2000

namespace IndiaLaw.Corpus.R.MizoramUniversityAct2000
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.MizoramUniversityAct2000.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"mizoram-university-act-2000", "47", "(5)(i)"⟩, ⟨"mizoram-university-act-2000", "47", "(iv)"⟩, "sub-clause (iv)"⟩,
  ⟨⟨"mizoram-university-act-2000", "47", "(4)"⟩, ⟨"mizoram-university-act-2000", "47", "(a)"⟩, "sub-clause (a)"⟩,
  ⟨⟨"mizoram-university-act-2000", "48", "(7)(i)"⟩, ⟨"mizoram-university-act-2000", "48", "(ii)"⟩, "sub-clause (ii)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.MizoramUniversityAct2000
