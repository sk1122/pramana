import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AndhraStateAct1953
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950

namespace IndiaLaw.Corpus.R.AndhraStateAct1953
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AndhraStateAct1953.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"andhra-state-act-1953", "10", "(3)"⟩, ⟨"andhra-state-act-1953", "10", "(2)(b)"⟩, "clause (b) of that sub-section"⟩,
  ⟨⟨"andhra-state-act-1953", "19", "(1)(b)"⟩, ⟨"andhra-state-act-1953", "19", "(d)"⟩, "sub-clause (d)"⟩,
  ⟨⟨"andhra-state-act-1953", "19", "(1)(b)"⟩, ⟨"andhra-state-act-1953", "19", "(e)"⟩, "sub-clause (e)"⟩,
  ⟨⟨"andhra-state-act-1953", "19", "(1)(a)"⟩, ⟨"andhra-state-act-1953", "19", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"andhra-state-act-1953", "19", "(2)"⟩, ⟨"andhra-state-act-1953", "19", "(1)/proviso(a)"⟩, "clause (a) of the proviso to sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.AndhraStateAct1953
