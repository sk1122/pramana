import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NorthEasternHillUniversityAct1973

namespace IndiaLaw.Corpus.R.NorthEasternHillUniversityAct1973
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NorthEasternHillUniversityAct1973.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"north-eastern-hill-university-act-1973", "42", "(4)(i)(a)"⟩, ⟨"north-eastern-hill-university-act-1973", "42", "(iv)"⟩, "sub-clause (iv)"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "42", "(3)"⟩, ⟨"north-eastern-hill-university-act-1973", "42", "(a)"⟩, "sub-clause (a)"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "50", "(7)(i)"⟩, ⟨"north-eastern-hill-university-act-1973", "50", "(ii)"⟩, "sub-clause (ii)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NorthEasternHillUniversityAct1973
