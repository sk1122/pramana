import IndiaLaw.Corpus.R.AdministratorsGeneralAct1963

namespace IndiaLaw.Corpus.R.AdministratorsGeneralAct1963
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"administrators-general-act-1963", "10", "(2)"⟩, ⟨"administrators-general-act-1963", "10", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"administrators-general-act-1963", "11", ""⟩, ⟨"administrators-general-act-1963", "9", ""⟩, "section 9 or section 10"⟩,
  ⟨⟨"administrators-general-act-1963", "11", ""⟩, ⟨"administrators-general-act-1963", "10", ""⟩, "section 9 or section 10"⟩,
  ⟨⟨"administrators-general-act-1963", "11", "(a)(i)"⟩, ⟨"administrators-general-act-1963", "11", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"administrators-general-act-1963", "12", ""⟩, ⟨"administrators-general-act-1963", "9", ""⟩, "section 9 or section 10"⟩,
  ⟨⟨"administrators-general-act-1963", "12", ""⟩, ⟨"administrators-general-act-1963", "10", ""⟩, "section 9 or section 10"⟩,
  ⟨⟨"administrators-general-act-1963", "15", ""⟩, ⟨"administrators-general-act-1963", "10", "(2)(c)"⟩, "clauses (c) and (d) of sub-section (2) of section 10"⟩,
  ⟨⟨"administrators-general-act-1963", "29", "(3)(i)"⟩, ⟨"administrators-general-act-1963", "29", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"administrators-general-act-1963", "30", "(1)"⟩, ⟨"administrators-general-act-1963", "29", ""⟩, "section 29"⟩,
  ⟨⟨"administrators-general-act-1963", "30", "(2)"⟩, ⟨"administrators-general-act-1963", "29", ""⟩, "section 29"⟩,
  ⟨⟨"administrators-general-act-1963", "30", "(3)"⟩, ⟨"administrators-general-act-1963", "30", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"administrators-general-act-1963", "31", ""⟩, ⟨"administrators-general-act-1963", "29", ""⟩, "section 29 or section 30"⟩,
  ⟨⟨"administrators-general-act-1963", "31", ""⟩, ⟨"administrators-general-act-1963", "30", ""⟩, "section 29 or section 30"⟩,
  ⟨⟨"administrators-general-act-1963", "32", ""⟩, ⟨"administrators-general-act-1963", "29", ""⟩, "section 29 or section 30"⟩,
  ⟨⟨"administrators-general-act-1963", "32", ""⟩, ⟨"administrators-general-act-1963", "30", ""⟩, "section 29 or section 30"⟩,
  ⟨⟨"administrators-general-act-1963", "32", "(a)"⟩, ⟨"administrators-general-act-1963", "30", ""⟩, "section 30"⟩,
  ⟨⟨"administrators-general-act-1963", "33", "(1)"⟩, ⟨"administrators-general-act-1963", "29", ""⟩, "section 29 or section 30"⟩,
  ⟨⟨"administrators-general-act-1963", "33", "(1)"⟩, ⟨"administrators-general-act-1963", "30", ""⟩, "section 29 or section 30"⟩,
  ⟨⟨"administrators-general-act-1963", "34", "(1)"⟩, ⟨"administrators-general-act-1963", "33", ""⟩, "section 33"⟩,
  ⟨⟨"administrators-general-act-1963", "35", ""⟩, ⟨"administrators-general-act-1963", "33", ""⟩, "section 33"⟩,
  ⟨⟨"administrators-general-act-1963", "36", ""⟩, ⟨"administrators-general-act-1963", "29", ""⟩, "section 29 or section 30"⟩,
  ⟨⟨"administrators-general-act-1963", "36", ""⟩, ⟨"administrators-general-act-1963", "30", ""⟩, "section 29 or section 30"⟩,
  ⟨⟨"administrators-general-act-1963", "36", ""⟩, ⟨"administrators-general-act-1963", "33", ""⟩, "section 33"⟩,
  ⟨⟨"administrators-general-act-1963", "37", "(a)"⟩, ⟨"administrators-general-act-1963", "29", ""⟩, "section 29 or section 30"⟩,
  ⟨⟨"administrators-general-act-1963", "37", "(a)"⟩, ⟨"administrators-general-act-1963", "30", ""⟩, "section 29 or section 30"⟩,
  ⟨⟨"administrators-general-act-1963", "42", "(1)"⟩, ⟨"administrators-general-act-1963", "41", ""⟩, "section 41"⟩,
  ⟨⟨"administrators-general-act-1963", "48", "(2)"⟩, ⟨"administrators-general-act-1963", "45", "(2)"⟩, "sub-section (2) of section 45"⟩,
  ⟨⟨"administrators-general-act-1963", "61", ""⟩, ⟨"administrators-general-act-1963", "56", ""⟩, "section 56"⟩,
  ⟨⟨"administrators-general-act-1963", "64", "(3)"⟩, ⟨"administrators-general-act-1963", "42", ""⟩, "section 42"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.AdministratorsGeneralAct1963
