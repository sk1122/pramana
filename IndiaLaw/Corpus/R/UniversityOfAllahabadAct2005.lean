import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.UniversityOfAllahabadAct2005

namespace IndiaLaw.Corpus.R.UniversityOfAllahabadAct2005
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.UniversityOfAllahabadAct2005.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"university-of-allahabad-act-2005", "46", "(4)"⟩, ⟨"university-of-allahabad-act-2005", "46", "(a)"⟩, "sub-clause (a)"⟩,
  ⟨⟨"university-of-allahabad-act-2005", "46", "(2)"⟩, ⟨"university-of-allahabad-act-2005", "46", "(c)"⟩, "sub-clauses (c) and (d) thereof"⟩,
  ⟨⟨"university-of-allahabad-act-2005", "46", "(2)"⟩, ⟨"university-of-allahabad-act-2005", "46", "(d)"⟩, "sub-clauses (c) and (d) thereof"⟩,
  ⟨⟨"university-of-allahabad-act-2005", "46", "(2)"⟩, ⟨"university-of-allahabad-act-2005", "46", "(h)"⟩, "sub-clauses (h) to (j) thereof"⟩,
  ⟨⟨"university-of-allahabad-act-2005", "46", "(2)"⟩, ⟨"university-of-allahabad-act-2005", "46", "(j)"⟩, "sub-clauses (h) to (j) thereof"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.UniversityOfAllahabadAct2005
