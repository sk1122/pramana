import IndiaLaw.Corpus.R.UniversityOfHyderabadAct1974

namespace IndiaLaw.Corpus.R.UniversityOfHyderabadAct1974
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"university-of-hyderabad-act-1974", "8", "(4)"⟩, ⟨"university-of-hyderabad-act-1974", "8", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "25", "(2)"⟩, ⟨"university-of-hyderabad-act-1974", "25", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "25", "(5)"⟩, ⟨"university-of-hyderabad-act-1974", "25", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "28", "(3)"⟩, ⟨"university-of-hyderabad-act-1974", "28", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "31", "(2)"⟩, ⟨"university-of-hyderabad-act-1974", "30", "(2)"⟩, "sub-section (2) of section 30"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "41", "(d)"⟩, ⟨"university-of-hyderabad-act-1974", "23", ""⟩, "section 23"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "41", "(d)"⟩, ⟨"university-of-hyderabad-act-1974", "25", ""⟩, "section 25"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "41", "(3)"⟩, ⟨"university-of-hyderabad-act-1974", "41", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "41", "(2)"⟩, ⟨"university-of-hyderabad-act-1974", "41", "(5)"⟩, "clause (5)"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "41", "(3)"⟩, ⟨"university-of-hyderabad-act-1974", "41", "(a)"⟩, "sub-clause (a)"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "41", "(2)"⟩, ⟨"university-of-hyderabad-act-1974", "41", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "46", "(4)"⟩, ⟨"university-of-hyderabad-act-1974", "23", "(3)"⟩, "sub-section (3) of section 23"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "48", "(2)"⟩, ⟨"university-of-hyderabad-act-1974", "48", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "56", "(2)"⟩, ⟨"university-of-hyderabad-act-1974", "56", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "57", "(4)"⟩, ⟨"university-of-hyderabad-act-1974", "57", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "57", "(4)"⟩, ⟨"university-of-hyderabad-act-1974", "57", "(3)"⟩, "clause (3)"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "58", "(2)"⟩, ⟨"university-of-hyderabad-act-1974", "58", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "58", "(3)"⟩, ⟨"university-of-hyderabad-act-1974", "58", "(1)(c)"⟩, "sub-clause (c) or sub-clause (d) of clause (1)"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "58", "(3)"⟩, ⟨"university-of-hyderabad-act-1974", "58", "(1)(d)"⟩, "sub-clause (c) or sub-clause (d) of clause (1)"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "61", "(5)"⟩, ⟨"university-of-hyderabad-act-1974", "61", "(4)"⟩, "clause (4)"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "65", "(2)"⟩, ⟨"university-of-hyderabad-act-1974", "65", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "68", "(1)"⟩, ⟨"university-of-hyderabad-act-1974", "26", "(2)"⟩, "sub-section (2) of section 26"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "68", "(2)"⟩, ⟨"university-of-hyderabad-act-1974", "26", ""⟩, "section 26"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "68", "(2)"⟩, ⟨"university-of-hyderabad-act-1974", "26", "(1)(o)"⟩, "clause (o) of sub-section (1) thereof"⟩,
  ⟨⟨"university-of-hyderabad-act-1974", "68", "(3)"⟩, ⟨"university-of-hyderabad-act-1974", "68", "(2)"⟩, "clause (2)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.UniversityOfHyderabadAct1974
