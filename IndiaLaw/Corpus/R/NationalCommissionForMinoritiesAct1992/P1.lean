import IndiaLaw.Corpus.R.NationalCommissionForMinoritiesAct1992

namespace IndiaLaw.Corpus.R.NationalCommissionForMinoritiesAct1992
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"national-commission-for-minorities-act-1992", "2", "(a)"⟩, ⟨"national-commission-for-minorities-act-1992", "3", ""⟩, "section 3"⟩,
  ⟨⟨"national-commission-for-minorities-act-1992", "4", "(3)"⟩, ⟨"national-commission-for-minorities-act-1992", "4", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"national-commission-for-minorities-act-1992", "4", "(4)"⟩, ⟨"national-commission-for-minorities-act-1992", "4", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"national-commission-for-minorities-act-1992", "6", ""⟩, ⟨"national-commission-for-minorities-act-1992", "5", ""⟩, "section 5"⟩,
  ⟨⟨"national-commission-for-minorities-act-1992", "6", ""⟩, ⟨"national-commission-for-minorities-act-1992", "10", "(1)"⟩, "sub-section (1) of section 10"⟩,
  ⟨⟨"national-commission-for-minorities-act-1992", "9", "(2)"⟩, ⟨"national-commission-for-minorities-act-1992", "9", "(1)(c)"⟩, "clause (c) of sub-section (1)"⟩,
  ⟨⟨"national-commission-for-minorities-act-1992", "9", "(3)"⟩, ⟨"national-commission-for-minorities-act-1992", "9", "(1)(c)"⟩, "clause (c) of sub-section (1)"⟩,
  ⟨⟨"national-commission-for-minorities-act-1992", "9", "(4)"⟩, ⟨"national-commission-for-minorities-act-1992", "9", "(1)(a)"⟩, "sub-clauses (a), (b) and (d) of sub-section (1)"⟩,
  ⟨⟨"national-commission-for-minorities-act-1992", "9", "(4)"⟩, ⟨"national-commission-for-minorities-act-1992", "9", "(1)(b)"⟩, "sub-clauses (a), (b) and (d) of sub-section (1)"⟩,
  ⟨⟨"national-commission-for-minorities-act-1992", "9", "(4)"⟩, ⟨"national-commission-for-minorities-act-1992", "9", "(1)(d)"⟩, "sub-clauses (a), (b) and (d) of sub-section (1)"⟩,
  ⟨⟨"national-commission-for-minorities-act-1992", "10", "(2)"⟩, ⟨"national-commission-for-minorities-act-1992", "10", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-commission-for-minorities-act-1992", "15", "(2)(a)"⟩, ⟨"national-commission-for-minorities-act-1992", "4", "(5)"⟩, "sub-section (5) of section 4"⟩,
  ⟨⟨"national-commission-for-minorities-act-1992", "15", "(2)(a)"⟩, ⟨"national-commission-for-minorities-act-1992", "5", "(2)"⟩, "sub-section (2) of section 5"⟩,
  ⟨⟨"national-commission-for-minorities-act-1992", "15", "(2)(c)"⟩, ⟨"national-commission-for-minorities-act-1992", "11", "(1)"⟩, "sub-section (1) of section 11"⟩,
  ⟨⟨"national-commission-for-minorities-act-1992", "15", "(2)(d)"⟩, ⟨"national-commission-for-minorities-act-1992", "12", ""⟩, "section 12"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NationalCommissionForMinoritiesAct1992
