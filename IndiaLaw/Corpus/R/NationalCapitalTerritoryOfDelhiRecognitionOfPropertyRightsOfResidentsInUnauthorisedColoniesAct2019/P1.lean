import IndiaLaw.Corpus.R.NationalCapitalTerritoryOfDelhiRecognitionOfPropertyRightsOfResidentsInUnauthorisedColoniesAct2019

namespace IndiaLaw.Corpus.R.NationalCapitalTerritoryOfDelhiRecognitionOfPropertyRightsOfResidentsInUnauthorisedColoniesAct2019
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"national-capital-territory-of-delhi-recognition-of-property-rights-of-residents-in-unauthorised-colonies-act-2019", "2", "(b)"⟩, ⟨"national-capital-territory-of-delhi-recognition-of-property-rights-of-residents-in-unauthorised-colonies-act-2019", "3", ""⟩, "Section 3"⟩,
  ⟨⟨"national-capital-territory-of-delhi-recognition-of-property-rights-of-residents-in-unauthorised-colonies-act-2019", "3", "(3)"⟩, ⟨"indian-stamp-act-1899", "27", ""⟩, "section 27 of the Indian Stamp Act, 1899"⟩,
  ⟨⟨"national-capital-territory-of-delhi-recognition-of-property-rights-of-residents-in-unauthorised-colonies-act-2019", "3", "(4)"⟩, ⟨"national-capital-territory-of-delhi-recognition-of-property-rights-of-residents-in-unauthorised-colonies-act-2019", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"national-capital-territory-of-delhi-recognition-of-property-rights-of-residents-in-unauthorised-colonies-act-2019", "3", "(5)"⟩, ⟨"national-capital-territory-of-delhi-recognition-of-property-rights-of-residents-in-unauthorised-colonies-act-2019", "3", "(4)"⟩, "sub-section (4)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NationalCapitalTerritoryOfDelhiRecognitionOfPropertyRightsOfResidentsInUnauthorisedColoniesAct2019
