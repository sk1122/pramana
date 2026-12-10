import IndiaLaw.Corpus.R.IndianInstitutesOfInformationTechnologyAct2014

namespace IndiaLaw.Corpus.R.IndianInstitutesOfInformationTechnologyAct2014
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "3", "(a)"⟩, ⟨"indian-institutes-of-information-technology-act-2014", "13", "(1)"⟩, "sub-section (1) of section 13"⟩,
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "3", "(b)"⟩, ⟨"indian-institutes-of-information-technology-act-2014", "13", "(2)"⟩, "sub-section (2) of section 13"⟩,
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "3", "(c)"⟩, ⟨"indian-institutes-of-information-technology-act-2014", "40", "(1)"⟩, "sub-section (1) of section 40"⟩,
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "15", "(1)"⟩, ⟨"indian-institutes-of-information-technology-act-2014", "6", ""⟩, "section 6"⟩,
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "15", "(2)"⟩, ⟨"indian-institutes-of-information-technology-act-2014", "15", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "17", "(2)"⟩, ⟨"indian-institutes-of-information-technology-act-2014", "17", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "27", "(2)"⟩, ⟨"indian-institutes-of-information-technology-act-2014", "27", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "27", "(3)(a)"⟩, ⟨"indian-institutes-of-information-technology-act-2014", "6", ""⟩, "section 6"⟩,
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "27", "(4)"⟩, ⟨"indian-institutes-of-information-technology-act-2014", "27", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "37", "(1)(a)"⟩, ⟨"indian-institutes-of-information-technology-act-2014", "37", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "37", "(3)"⟩, ⟨"indian-institutes-of-information-technology-act-2014", "37", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "41", "(3)"⟩, ⟨"indian-institutes-of-information-technology-act-2014", "40", "(2)(ii)"⟩, "clause (ii) of sub-section (2) of section 40"⟩,
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "42", "(2)"⟩, ⟨"indian-institutes-of-information-technology-act-2014", "42", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "43", "(2)(a)"⟩, ⟨"indian-institutes-of-information-technology-act-2014", "41", "(5)"⟩, "sub-section (5) of section 41"⟩,
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "43", "(2)(b)"⟩, ⟨"indian-institutes-of-information-technology-act-2014", "42", "(4)"⟩, "sub-section (4) of section 42"⟩,
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "47", ""⟩, ⟨"right-to-information-act-2005", "2", "(h)"⟩, "clause (h) of section 2 of the Right to Information Act, 2005"⟩,
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "48", "(1)(d)"⟩, ⟨"indian-institutes-of-information-technology-act-2014", "7", "(1)(c)"⟩, "clause (c)of sub-section (1) of section 7"⟩,
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "48", "(2)"⟩, ⟨"indian-institutes-of-information-technology-act-2014", "48", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "50", ""⟩, ⟨"indian-institutes-of-information-technology-act-2014", "4", ""⟩, "section 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IndianInstitutesOfInformationTechnologyAct2014
