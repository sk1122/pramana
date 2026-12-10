import IndiaLaw.Corpus.R.PoliceAct1861

namespace IndiaLaw.Corpus.R.PoliceAct1861
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"police-act-1861", "1", ""⟩, ⟨"police-act-1861", "3", ""⟩, "section3"⟩,
  ⟨⟨"police-act-1861", "8", ""⟩, ⟨"police-act-1861", "4", ""⟩, "section 4"⟩,
  ⟨⟨"police-act-1861", "15", "(2)"⟩, ⟨"police-act-1861", "15", "(5)"⟩, "sub-section (5)"⟩,
  ⟨⟨"police-act-1861", "15", "(6)"⟩, ⟨"police-act-1861", "15", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"police-act-1861", "15A", "(3)"⟩, ⟨"police-act-1861", "15A", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"police-act-1861", "15A", "(6)"⟩, ⟨"police-act-1861", "15", ""⟩, "section 15"⟩,
  ⟨⟨"police-act-1861", "15A", "(1)(b)"⟩, ⟨"police-act-1861", "3", ""⟩, "Section (3)"⟩,
  ⟨⟨"police-act-1861", "15A", "(4)"⟩, ⟨"police-act-1861", "15A", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"police-act-1861", "15A", "(5)(a)"⟩, ⟨"police-act-1861", "15", ""⟩, "section 15"⟩,
  ⟨⟨"police-act-1861", "15A", "(5)(a)(iv)"⟩, ⟨"police-act-1861", "15A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"police-act-1861", "16", "(1)"⟩, ⟨"police-act-1861", "13", ""⟩, "sections 13, 14, 15 and 15A"⟩,
  ⟨⟨"police-act-1861", "16", "(1)"⟩, ⟨"police-act-1861", "14", ""⟩, "sections 13, 14, 15 and 15A"⟩,
  ⟨⟨"police-act-1861", "16", "(1)"⟩, ⟨"police-act-1861", "15", ""⟩, "sections 13, 14, 15 and 15A"⟩,
  ⟨⟨"police-act-1861", "16", "(1)"⟩, ⟨"police-act-1861", "15A", ""⟩, "sections 13, 14, 15 and 15A"⟩,
  ⟨⟨"police-act-1861", "16", "(3)"⟩, ⟨"police-act-1861", "15A", ""⟩, "section 15A"⟩,
  ⟨⟨"police-act-1861", "23", ""⟩, ⟨"police-act-1861", "23", ""⟩, "section 23"⟩,
  ⟨⟨"police-act-1861", "27", "(1)"⟩, ⟨"police-act-1861", "2", ""⟩, "section (2)"⟩,
  ⟨⟨"police-act-1861", "27", "(1)"⟩, ⟨"police-act-1861", "26", ""⟩, "section 26"⟩,
  ⟨⟨"police-act-1861", "34", ""⟩, ⟨"police-act-1861", "34", ""⟩, "section 34"⟩,
  ⟨⟨"police-act-1861", "34", ""⟩, ⟨"police-act-1861", "32", ""⟩, "sections 32 and 34"⟩,
  ⟨⟨"police-act-1861", "34", "(a)"⟩, ⟨"public-gambling-act-1867", "3", ""⟩, "section 3 of that Act"⟩,
  ⟨⟨"police-act-1861", "34", "(a)"⟩, ⟨"police-act-1861", "34", ""⟩, "section 34 of the Police Act, 1861"⟩,
  ⟨⟨"police-act-1861", "37", ""⟩, ⟨"police-act-1861", "34", ""⟩, "section 34"⟩,
  ⟨⟨"police-act-1861", "45", "(2)(b)"⟩, ⟨"police-act-1861", "15A", ""⟩, "section 15A"⟩,
  ⟨⟨"police-act-1861", "47", ""⟩, ⟨"police-act-1861", "8", ""⟩, "section 8"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PoliceAct1861
