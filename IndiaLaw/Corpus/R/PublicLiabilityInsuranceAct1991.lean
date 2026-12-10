import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NationalGreenTribunalAct2010
import IndiaLaw.Corpus.A.PublicLiabilityInsuranceAct1991

namespace IndiaLaw.Corpus.R.PublicLiabilityInsuranceAct1991
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NationalGreenTribunalAct2010.index, IndiaLaw.Corpus.A.PublicLiabilityInsuranceAct1991.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"public-liability-insurance-act-1991", "14", "(1)"⟩, ⟨"public-liability-insurance-act-1991", "4", "(2A)"⟩, "sub-section (1), sub-section (2), sub-section (2A) or sub-section (2C) of section 4"⟩,
  ⟨⟨"public-liability-insurance-act-1991", "15A", "(2)"⟩, ⟨"public-liability-insurance-act-1991", "4", "(2A)"⟩, "sub-section (1), sub-section (2), sub-section (2A) or sub-section (2C) of section 4"⟩,
  ⟨⟨"public-liability-insurance-act-1991", "23", "(2)(e)"⟩, ⟨"public-liability-insurance-act-1991", "18", "(b)"⟩, "clause (b) of section 18"⟩,
  ⟨⟨"public-liability-insurance-act-1991", "23", "(2)(ed)"⟩, ⟨"public-liability-insurance-act-1991", "7A", "(1A)(d)"⟩, "clause (d) of sub-section (1A) of section 7A"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PublicLiabilityInsuranceAct1991
