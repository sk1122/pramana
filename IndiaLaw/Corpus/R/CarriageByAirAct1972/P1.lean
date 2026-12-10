import IndiaLaw.Corpus.R.CarriageByAirAct1972

namespace IndiaLaw.Corpus.R.CarriageByAirAct1972
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"carriage-by-air-act-1972", "5", "(3)"⟩, ⟨"carriage-by-air-act-1972", "5", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"carriage-by-air-act-1972", "5", "(4)"⟩, ⟨"carriage-by-air-act-1972", "5", "(5)"⟩, "sub-section (5)"⟩,
  ⟨⟨"carriage-by-air-act-1972", "8", "(1)"⟩, ⟨"carriage-by-air-act-1972", "3", ""⟩, "section 3 or section 5 or section 6"⟩,
  ⟨⟨"carriage-by-air-act-1972", "8", "(1)"⟩, ⟨"carriage-by-air-act-1972", "5", ""⟩, "section 3 or section 5 or section 6"⟩,
  ⟨⟨"carriage-by-air-act-1972", "8", "(1)"⟩, ⟨"carriage-by-air-act-1972", "6", ""⟩, "section 3 or section 5 or section 6"⟩,
  ⟨⟨"carriage-by-air-act-1972", "8", "(2)"⟩, ⟨"carriage-by-air-act-1972", "4", ""⟩, "section 4 or section 5 or section 6"⟩,
  ⟨⟨"carriage-by-air-act-1972", "8", "(2)"⟩, ⟨"carriage-by-air-act-1972", "5", ""⟩, "section 4 or section 5 or section 6"⟩,
  ⟨⟨"carriage-by-air-act-1972", "8", "(2)"⟩, ⟨"carriage-by-air-act-1972", "6", ""⟩, "section 4 or section 5 or section 6"⟩,
  ⟨⟨"carriage-by-air-act-1972", "8", "(3)"⟩, ⟨"carriage-by-air-act-1972", "4A", ""⟩, "section 4A or section 5 or section 6A"⟩,
  ⟨⟨"carriage-by-air-act-1972", "8", "(3)"⟩, ⟨"carriage-by-air-act-1972", "5", ""⟩, "section 4A or section 5 or section 6A"⟩,
  ⟨⟨"carriage-by-air-act-1972", "8", "(3)"⟩, ⟨"carriage-by-air-act-1972", "6A", ""⟩, "section 4A or section 5 or section 6A"⟩,
  ⟨⟨"carriage-by-air-act-1972", "8A", "(2)"⟩, ⟨"carriage-by-air-act-1972", "3", ""⟩, "section 3"⟩,
  ⟨⟨"carriage-by-air-act-1972", "9", "(2)"⟩, ⟨"carriage-by-air-act-1972", "4", ""⟩, "section 4"⟩,
  ⟨⟨"carriage-by-air-act-1972", "9", "(2)"⟩, ⟨"carriage-by-air-act-1972", "4A", ""⟩, "section 4A"⟩,
  ⟨⟨"carriage-by-air-act-1972", "9", "(2)"⟩, ⟨"carriage-by-air-act-1972", "3", "(2)"⟩, "sub-section (2) of section 3"⟩,
  ⟨⟨"carriage-by-air-act-1972", "9", "(2)"⟩, ⟨"carriage-by-air-act-1972", "4", "(2)"⟩, "sub-section (2) of section 4"⟩,
  ⟨⟨"carriage-by-air-act-1972", "9", "(2)"⟩, ⟨"carriage-by-air-act-1972", "4A", "(2)"⟩, "sub-section (2) of section 4A"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CarriageByAirAct1972
