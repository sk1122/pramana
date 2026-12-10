import IndiaLaw.Corpus.R.RashtriyaRakshaUniversityAct2020

namespace IndiaLaw.Corpus.R.RashtriyaRakshaUniversityAct2020
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"rashtriya-raksha-university-act-2020", "3", "(a)"⟩, ⟨"rashtriya-raksha-university-act-2020", "17", ""⟩, "section 17"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "3", "(d)"⟩, ⟨"rashtriya-raksha-university-act-2020", "25", ""⟩, "section 25"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "3", "(h)"⟩, ⟨"rashtriya-raksha-university-act-2020", "16", ""⟩, "section 16"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "3", "(i)"⟩, ⟨"rashtriya-raksha-university-act-2020", "19", ""⟩, "section 19"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "3", "(j)"⟩, ⟨"rashtriya-raksha-university-act-2020", "31", ""⟩, "section 31"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "3", "(k)"⟩, ⟨"rashtriya-raksha-university-act-2020", "13", ""⟩, "section 13"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "3", "(m)"⟩, ⟨"rashtriya-raksha-university-act-2020", "23", ""⟩, "section 23"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "3", "(n)"⟩, ⟨"rashtriya-raksha-university-act-2020", "24", ""⟩, "section 24"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "3", "(s)"⟩, ⟨"rashtriya-raksha-university-act-2020", "4", ""⟩, "section 4"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "3", "(t)"⟩, ⟨"rashtriya-raksha-university-act-2020", "22", ""⟩, "section 22"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "7", "(2)"⟩, ⟨"rashtriya-raksha-university-act-2020", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "15", "(3)"⟩, ⟨"rashtriya-raksha-university-act-2020", "15", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "33", "(2)"⟩, ⟨"rashtriya-raksha-university-act-2020", "33", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "37", "(2)"⟩, ⟨"rashtriya-raksha-university-act-2020", "37", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "40", "(4)"⟩, ⟨"rashtriya-raksha-university-act-2020", "40", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "41", "(2)"⟩, ⟨"rashtriya-raksha-university-act-2020", "40", "(2)"⟩, "sub-sections (2), (3), (4) and (5) of section 40"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "41", "(2)"⟩, ⟨"rashtriya-raksha-university-act-2020", "40", "(3)"⟩, "sub-sections (2), (3), (4) and (5) of section 40"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "41", "(2)"⟩, ⟨"rashtriya-raksha-university-act-2020", "40", "(4)"⟩, "sub-sections (2), (3), (4) and (5) of section 40"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "41", "(2)"⟩, ⟨"rashtriya-raksha-university-act-2020", "40", "(5)"⟩, "sub-sections (2), (3), (4) and (5) of section 40"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "45", ""⟩, ⟨"right-to-information-act-2005", "2", "(h)"⟩, "clause (h) of section 2 of that Act"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "53", "(2)(p)"⟩, ⟨"right-to-information-act-2005", "2", "(h)"⟩, "clause (h) of section 2 of the Right to Information Act, 2005"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.RashtriyaRakshaUniversityAct2020
