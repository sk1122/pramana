import IndiaLaw.Corpus.R.CoalIndiaRegulationOfTransfersAndValidationAct2000

namespace IndiaLaw.Corpus.R.CoalIndiaRegulationOfTransfersAndValidationAct2000
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"coal-india-regulation-of-transfers-and-validation-act-2000", "3", "(2)"⟩, ⟨"coal-india-regulation-of-transfers-and-validation-act-2000", "3", "(1)"⟩, "sub-section(1)"⟩,
  ⟨⟨"coal-india-regulation-of-transfers-and-validation-act-2000", "4", ""⟩, ⟨"coal-india-regulation-of-transfers-and-validation-act-2000", "3", "(1)"⟩, "sub-section (1) of section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CoalIndiaRegulationOfTransfersAndValidationAct2000
