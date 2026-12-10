import IndiaLaw.Corpus.R.TaxationLawsContinuationAndValidationOfRecoveryProceedingsAct1964

namespace IndiaLaw.Corpus.R.TaxationLawsContinuationAndValidationOfRecoveryProceedingsAct1964
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"taxation-laws-continuation-and-validation-of-recovery-proceedings-act-1964", "4", ""⟩, ⟨"taxation-laws-continuation-and-validation-of-recovery-proceedings-act-1964", "2", "(c)"⟩, "clause (c) of section 2"⟩,
  ⟨⟨"taxation-laws-continuation-and-validation-of-recovery-proceedings-act-1964", "7", "(2)"⟩, ⟨"taxation-laws-continuation-and-validation-of-recovery-proceedings-act-1964", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.TaxationLawsContinuationAndValidationOfRecoveryProceedingsAct1964
