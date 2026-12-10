import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ProbationOfOffendersAct1958

namespace IndiaLaw.Corpus.R.ProbationOfOffendersAct1958
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ProbationOfOffendersAct1958.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"probation-of-offenders-act-1958", "9", "(4)"⟩, ⟨"probation-of-offenders-act-1958", "9", "(3)(b)"⟩, "clause (b) of sub-section (3)"⟩,
  ⟨⟨"probation-of-offenders-act-1958", "17", "(2)(c)"⟩, ⟨"probation-of-offenders-act-1958", "13", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 13"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ProbationOfOffendersAct1958
