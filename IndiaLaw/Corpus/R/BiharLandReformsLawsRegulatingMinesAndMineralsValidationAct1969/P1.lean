import IndiaLaw.Corpus.R.BiharLandReformsLawsRegulatingMinesAndMineralsValidationAct1969

namespace IndiaLaw.Corpus.R.BiharLandReformsLawsRegulatingMinesAndMineralsValidationAct1969
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"bihar-land-reforms-laws-regulating-mines-and-minerals-validation-act-1969", "2", "(3)"⟩, ⟨"bihar-land-reforms-laws-regulating-mines-and-minerals-validation-act-1969", "2", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bihar-land-reforms-laws-regulating-mines-and-minerals-validation-act-1969", "2", "(3)"⟩, ⟨"bihar-land-reforms-laws-regulating-mines-and-minerals-validation-act-1969", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.BiharLandReformsLawsRegulatingMinesAndMineralsValidationAct1969
