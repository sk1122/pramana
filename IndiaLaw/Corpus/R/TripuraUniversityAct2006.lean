import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.TripuraUniversityAct2006

namespace IndiaLaw.Corpus.R.TripuraUniversityAct2006
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.TripuraUniversityAct2006.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"tripura-university-act-2006", "48", "(5)(i)"⟩, ⟨"tripura-university-act-2006", "48", "(iv)"⟩, "sub-clause (iv)"⟩,
  ⟨⟨"tripura-university-act-2006", "48", "(4)"⟩, ⟨"tripura-university-act-2006", "48", "(a)"⟩, "sub-clause (a)"⟩,
  ⟨⟨"tripura-university-act-2006", "48", "(6)(i)"⟩, ⟨"tripura-university-act-2006", "48", "(ii)"⟩, "sub-clause (ii)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.TripuraUniversityAct2006
