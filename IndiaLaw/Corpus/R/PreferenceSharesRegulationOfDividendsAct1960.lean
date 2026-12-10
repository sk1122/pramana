import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.PreferenceSharesRegulationOfDividendsAct1960

namespace IndiaLaw.Corpus.R.PreferenceSharesRegulationOfDividendsAct1960
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.PreferenceSharesRegulationOfDividendsAct1960.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"preference-shares-regulation-of-dividends-act-1960", "2", "(b)"⟩, ⟨"preference-shares-regulation-of-dividends-act-1960", "2", "(17)(ii)"⟩, "sub-clause (ii) of clause (17) of the said section"⟩,
  ⟨⟨"preference-shares-regulation-of-dividends-act-1960", "6", ""⟩, ⟨"preference-shares-regulation-of-dividends-act-1960", "85", "(1)/expl1"⟩, "clause (i) of the Explanation to sub-section (1) of section 85"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.PreferenceSharesRegulationOfDividendsAct1960
