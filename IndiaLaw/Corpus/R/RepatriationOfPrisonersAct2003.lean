import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.RepatriationOfPrisonersAct2003

namespace IndiaLaw.Corpus.R.RepatriationOfPrisonersAct2003
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.RepatriationOfPrisonersAct2003.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"repatriation-of-prisoners-act-2003", "14", "(2)(c)"⟩, ⟨"repatriation-of-prisoners-act-2003", "13", "(4)(d)"⟩, "clause (d) of sub-section (4) of section 13"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.RepatriationOfPrisonersAct2003
