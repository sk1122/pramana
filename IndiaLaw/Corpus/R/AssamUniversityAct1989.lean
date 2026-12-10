import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AssamUniversityAct1989

namespace IndiaLaw.Corpus.R.AssamUniversityAct1989
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AssamUniversityAct1989.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"assam-university-act-1989", "43", "(e)"⟩, ⟨"assam-university-act-1989", "22", ""⟩, "section 22"⟩,
  ⟨⟨"assam-university-act-1989", "45", "(5)(i)"⟩, ⟨"assam-university-act-1989", "45", "(iv)"⟩, "sub-section (iv)"⟩,
  ⟨⟨"assam-university-act-1989", "45", "(4)"⟩, ⟨"assam-university-act-1989", "45", "(a)"⟩, "sub-clause (a)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.AssamUniversityAct1989
