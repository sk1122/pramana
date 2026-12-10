import IndiaLaw.Corpus.R.NationalCommissionForWomenAct1990

namespace IndiaLaw.Corpus.R.NationalCommissionForWomenAct1990
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"national-commission-for-women-act-1990", "2", "(a)"⟩, ⟨"national-commission-for-women-act-1990", "3", ""⟩, "section 3"⟩,
  ⟨⟨"national-commission-for-women-act-1990", "4", "(3)"⟩, ⟨"national-commission-for-women-act-1990", "4", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"national-commission-for-women-act-1990", "4", "(4)"⟩, ⟨"national-commission-for-women-act-1990", "4", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"national-commission-for-women-act-1990", "6", ""⟩, ⟨"national-commission-for-women-act-1990", "5", ""⟩, "section 5"⟩,
  ⟨⟨"national-commission-for-women-act-1990", "6", ""⟩, ⟨"national-commission-for-women-act-1990", "11", "(1)"⟩, "sub-section (1) of section 11"⟩,
  ⟨⟨"national-commission-for-women-act-1990", "8", "(2)"⟩, ⟨"national-commission-for-women-act-1990", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-commission-for-women-act-1990", "10", "(2)"⟩, ⟨"national-commission-for-women-act-1990", "10", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"national-commission-for-women-act-1990", "10", "(4)"⟩, ⟨"national-commission-for-women-act-1990", "10", "(4)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"national-commission-for-women-act-1990", "10", "(4)"⟩, ⟨"national-commission-for-women-act-1990", "10", "(1)(f)(i)"⟩, "sub-clause (i) of clause (f) of sub-section (1)"⟩,
  ⟨⟨"national-commission-for-women-act-1990", "11", "(2)"⟩, ⟨"national-commission-for-women-act-1990", "11", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-commission-for-women-act-1990", "17", "(2)(a)"⟩, ⟨"national-commission-for-women-act-1990", "4", "(5)"⟩, "sub-section (5) of section 4"⟩,
  ⟨⟨"national-commission-for-women-act-1990", "17", "(2)(a)"⟩, ⟨"national-commission-for-women-act-1990", "5", "(2)"⟩, "sub-section (2) of section 5"⟩,
  ⟨⟨"national-commission-for-women-act-1990", "17", "(2)(b)"⟩, ⟨"national-commission-for-women-act-1990", "8", "(3)"⟩, "sub-section (3) of section 8"⟩,
  ⟨⟨"national-commission-for-women-act-1990", "17", "(2)(d)"⟩, ⟨"national-commission-for-women-act-1990", "12", "(1)"⟩, "sub-section (1) of section 12"⟩,
  ⟨⟨"national-commission-for-women-act-1990", "17", "(2)(e)"⟩, ⟨"national-commission-for-women-act-1990", "13", ""⟩, "section 13"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NationalCommissionForWomenAct1990
