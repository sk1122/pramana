import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.EnvironmentProtectionAct1986
import IndiaLaw.Corpus.A.NationalGreenTribunalAct2010

namespace IndiaLaw.Corpus.R.EnvironmentProtectionAct1986
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.EnvironmentProtectionAct1986.index, IndiaLaw.Corpus.A.NationalGreenTribunalAct2010.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"environment-protection-act-1986", "25", "(2)(ga)"⟩, ⟨"environment-protection-act-1986", "15C", "(4)(f)"⟩, "clause (f) of sub-section (4) of section 15C"⟩,
  ⟨⟨"environment-protection-act-1986", "25", "(2)(gb)"⟩, ⟨"environment-protection-act-1986", "16", "(2)(c)"⟩, "clause (c) of sub-section (2) of section 16"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.EnvironmentProtectionAct1986
