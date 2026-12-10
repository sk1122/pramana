import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CopyrightAct1957
import IndiaLaw.Corpus.A.EconomicOffencesInapplicabilityOfLimitationAct1974

namespace IndiaLaw.Corpus.R.EconomicOffencesInapplicabilityOfLimitationAct1974
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CopyrightAct1957.index, IndiaLaw.Corpus.A.EconomicOffencesInapplicabilityOfLimitationAct1974.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"economic-offences-inapplicability-of-limitation-act-1974", "2", "(i)"⟩, ⟨"economic-offences-inapplicability-of-limitation-act-1974", "2", "(ii)"⟩, "clause (i) or clause (ii)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.EconomicOffencesInapplicabilityOfLimitationAct1974
