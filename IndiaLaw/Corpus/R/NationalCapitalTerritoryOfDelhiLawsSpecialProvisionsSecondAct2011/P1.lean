import IndiaLaw.Corpus.R.NationalCapitalTerritoryOfDelhiLawsSpecialProvisionsSecondAct2011

namespace IndiaLaw.Corpus.R.NationalCapitalTerritoryOfDelhiLawsSpecialProvisionsSecondAct2011
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"national-capital-territory-of-delhi-laws-special-provisions-second-act-2011", "1", "(3)"⟩, ⟨"general-clauses-act-1897", "6", ""⟩, "section 6 of the General Clauses Act, 1897"⟩,
  ⟨⟨"national-capital-territory-of-delhi-laws-special-provisions-second-act-2011", "2", "(1)(a)"⟩, ⟨"delhi-development-act-1957", "57", "(1)"⟩, "sub-section (1) of section 57 of the Delhi Development Act, 1957"⟩,
  ⟨⟨"national-capital-territory-of-delhi-laws-special-provisions-second-act-2011", "2", "(1)(b)"⟩, ⟨"delhi-municipal-corporation-act-1957", "2", "(11)"⟩, "clause (11) of section 2 of the Delhi Municipal Corporation Act, 1957"⟩,
  ⟨⟨"national-capital-territory-of-delhi-laws-special-provisions-second-act-2011", "7", "(2)"⟩, ⟨"national-capital-territory-of-delhi-laws-special-provisions-second-act-2011", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-capital-territory-of-delhi-laws-special-provisions-second-act-2011", "7", "(2)(ii)"⟩, ⟨"national-capital-territory-of-delhi-laws-special-provisions-second-act-2011", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-capital-territory-of-delhi-laws-special-provisions-second-act-2011", "7", "(3)"⟩, ⟨"national-capital-territory-of-delhi-laws-special-provisions-second-act-2011", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-capital-territory-of-delhi-laws-special-provisions-second-act-2011", "7", "(3)(a)"⟩, ⟨"national-capital-territory-of-delhi-laws-special-provisions-second-act-2011", "7", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"national-capital-territory-of-delhi-laws-special-provisions-second-act-2011", "7", "(4)"⟩, ⟨"national-capital-territory-of-delhi-laws-special-provisions-second-act-2011", "7", "(2)"⟩, "sub-section (2) or sub-section (3)"⟩,
  ⟨⟨"national-capital-territory-of-delhi-laws-special-provisions-second-act-2011", "7", "(4)"⟩, ⟨"national-capital-territory-of-delhi-laws-special-provisions-second-act-2011", "7", "(3)"⟩, "sub-section (2) or sub-section (3)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NationalCapitalTerritoryOfDelhiLawsSpecialProvisionsSecondAct2011
