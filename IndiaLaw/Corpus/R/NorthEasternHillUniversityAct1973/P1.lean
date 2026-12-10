import IndiaLaw.Corpus.R.NorthEasternHillUniversityAct1973

namespace IndiaLaw.Corpus.R.NorthEasternHillUniversityAct1973
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"north-eastern-hill-university-act-1973", "8", "(4)"⟩, ⟨"north-eastern-hill-university-act-1973", "8", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "25", "(2)"⟩, ⟨"north-eastern-hill-university-act-1973", "25", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "25", "(5)"⟩, ⟨"north-eastern-hill-university-act-1973", "25", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "28", "(3)"⟩, ⟨"north-eastern-hill-university-act-1973", "28", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "31", "(2)"⟩, ⟨"north-eastern-hill-university-act-1973", "30", "(2)"⟩, "sub-section (2) of section 30"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "41", "(d)"⟩, ⟨"north-eastern-hill-university-act-1973", "23", ""⟩, "section 23"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "42", ""⟩, ⟨"north-eastern-hill-university-act-1973", "25", ""⟩, "section 25"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "42", "(3)"⟩, ⟨"north-eastern-hill-university-act-1973", "42", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "42", "(2)"⟩, ⟨"north-eastern-hill-university-act-1973", "42", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "46", "(3)"⟩, ⟨"north-eastern-hill-university-act-1973", "23", "(3)"⟩, "sub-section (3) of section 23"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "53", "(6)"⟩, ⟨"north-eastern-hill-university-act-1973", "53", "(5)"⟩, "clause (5)"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "56", "(2)"⟩, ⟨"north-eastern-hill-university-act-1973", "56", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "57", "(4)"⟩, ⟨"north-eastern-hill-university-act-1973", "57", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "57", "(4)"⟩, ⟨"north-eastern-hill-university-act-1973", "57", "(3)"⟩, "clause (3)"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "58", "(2)"⟩, ⟨"north-eastern-hill-university-act-1973", "58", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "58", "(3)"⟩, ⟨"north-eastern-hill-university-act-1973", "58", "(1)(c)"⟩, "sub-clause (c) or sub-clause (d) of clause (1)"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "58", "(3)"⟩, ⟨"north-eastern-hill-university-act-1973", "58", "(1)(d)"⟩, "sub-clause (c) or sub-clause (d) of clause (1)"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "61", "(5)"⟩, ⟨"north-eastern-hill-university-act-1973", "61", "(4)"⟩, "clause (4)"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "63", "(3)"⟩, ⟨"north-eastern-hill-university-act-1973", "63", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "63", "(6)"⟩, ⟨"north-eastern-hill-university-act-1973", "63", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "67", "(2)"⟩, ⟨"north-eastern-hill-university-act-1973", "67", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "71", "(1)"⟩, ⟨"north-eastern-hill-university-act-1973", "26", "(2)"⟩, "sub-section (2) of section 26"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "71", "(2)"⟩, ⟨"north-eastern-hill-university-act-1973", "26", ""⟩, "section 26"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "71", "(2)"⟩, ⟨"north-eastern-hill-university-act-1973", "26", "(1)(n)"⟩, "clause (n) of sub-section (1) thereof"⟩,
  ⟨⟨"north-eastern-hill-university-act-1973", "71", "(3)"⟩, ⟨"north-eastern-hill-university-act-1973", "71", "(2)"⟩, "clause (2)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NorthEasternHillUniversityAct1973
