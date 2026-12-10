import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.PondicherryUniversityAct1985

namespace IndiaLaw.Corpus.R.PondicherryUniversityAct1985
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.PondicherryUniversityAct1985.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"pondicherry-university-act-1985", "44", "(4)(i)(a)"⟩, ⟨"pondicherry-university-act-1985", "44", "(iv)"⟩, "sub-clause (iv)"⟩,
  ⟨⟨"pondicherry-university-act-1985", "44", "(3)"⟩, ⟨"pondicherry-university-act-1985", "44", "(a)"⟩, "sub-clause (a)"⟩,
  ⟨⟨"pondicherry-university-act-1985", "49", "(7)(i)"⟩, ⟨"pondicherry-university-act-1985", "49", "(ii)"⟩, "sub-clause (ii)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PondicherryUniversityAct1985
