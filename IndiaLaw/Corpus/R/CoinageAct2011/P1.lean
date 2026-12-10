import IndiaLaw.Corpus.R.CoinageAct2011

namespace IndiaLaw.Corpus.R.CoinageAct2011
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"coinage-act-2011", "4", ""⟩, ⟨"coinage-act-2011", "3", ""⟩, "section 3"⟩,
  ⟨⟨"coinage-act-2011", "5", ""⟩, ⟨"coinage-act-2011", "4", ""⟩, "section 4"⟩,
  ⟨⟨"coinage-act-2011", "6", "(1)"⟩, ⟨"coinage-act-2011", "4", ""⟩, "section 4"⟩,
  ⟨⟨"coinage-act-2011", "7", "(2)"⟩, ⟨"coinage-act-2011", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"coinage-act-2011", "7", "(2)"⟩, ⟨"coinage-act-2011", "1", ""⟩, "section (1)"⟩,
  ⟨⟨"coinage-act-2011", "7", "(3)"⟩, ⟨"coinage-act-2011", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"coinage-act-2011", "8", ""⟩, ⟨"coinage-act-2011", "6", ""⟩, "section 6"⟩,
  ⟨⟨"coinage-act-2011", "9", "(1)(a)"⟩, ⟨"coinage-act-2011", "5", ""⟩, "section 5"⟩,
  ⟨⟨"coinage-act-2011", "9", "(2)"⟩, ⟨"coinage-act-2011", "9", "(1)(a)"⟩, "clause (a) of sub-section (1)"⟩,
  ⟨⟨"coinage-act-2011", "10", ""⟩, ⟨"coinage-act-2011", "9", ""⟩, "section 9"⟩,
  ⟨⟨"coinage-act-2011", "12", "(2)"⟩, ⟨"coinage-act-2011", "12", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"coinage-act-2011", "13", ""⟩, ⟨"coinage-act-2011", "12", ""⟩, "section 12"⟩,
  ⟨⟨"coinage-act-2011", "14", "(1)(a)"⟩, ⟨"coinage-act-2011", "4", ""⟩, "section 4"⟩,
  ⟨⟨"coinage-act-2011", "14", "(2)"⟩, ⟨"coinage-act-2011", "14", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"coinage-act-2011", "15", "(2)"⟩, ⟨"coinage-act-2011", "15", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"coinage-act-2011", "16", "(2)"⟩, ⟨"coinage-act-2011", "16", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"coinage-act-2011", "20", "(i)"⟩, ⟨"coinage-act-2011", "2", ""⟩, "section 2"⟩,
  ⟨⟨"coinage-act-2011", "24", "(2)(a)"⟩, ⟨"coinage-act-2011", "2", "(f)"⟩, "clause (f) of section 2"⟩,
  ⟨⟨"coinage-act-2011", "24", "(2)(b)"⟩, ⟨"coinage-act-2011", "2", "(i)"⟩, "clause (i) of section 2"⟩,
  ⟨⟨"coinage-act-2011", "24", "(2)(c)"⟩, ⟨"coinage-act-2011", "2", "(l)"⟩, "clause (l) of section 2"⟩,
  ⟨⟨"coinage-act-2011", "24", "(2)(d)"⟩, ⟨"coinage-act-2011", "4", ""⟩, "section 4"⟩,
  ⟨⟨"coinage-act-2011", "24", "(2)(e)"⟩, ⟨"coinage-act-2011", "5", ""⟩, "section 5"⟩,
  ⟨⟨"coinage-act-2011", "27", "(2)"⟩, ⟨"coinage-act-2011", "27", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"coinage-act-2011", "27", "(3)"⟩, ⟨"coinage-act-2011", "27", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"coinage-act-2011", "27", "(3)"⟩, ⟨"general-clauses-act-1897", "6", ""⟩, "section 6 of the General Clauses Act, 1897"⟩,
  ⟨⟨"coinage-act-2011", "28", ""⟩, ⟨"coinage-act-2011", "27", "(1)"⟩, "sub-section (1) of section 27"⟩,
  ⟨⟨"coinage-act-2011", "28", "(a)"⟩, ⟨"coinage-act-2011", "9", ""⟩, "section 9"⟩,
  ⟨⟨"coinage-act-2011", "28", "(a)"⟩, ⟨"coinage-act-2011", "10", ""⟩, "section 10"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CoinageAct2011
