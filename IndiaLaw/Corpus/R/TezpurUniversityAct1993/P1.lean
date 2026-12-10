import IndiaLaw.Corpus.R.TezpurUniversityAct1993

namespace IndiaLaw.Corpus.R.TezpurUniversityAct1993
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"tezpur-university-act-1993", "9", "(4)"⟩, ⟨"tezpur-university-act-1993", "9", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"tezpur-university-act-1993", "9", "(5)"⟩, ⟨"tezpur-university-act-1993", "9", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"tezpur-university-act-1993", "27", "(2)"⟩, ⟨"tezpur-university-act-1993", "27", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"tezpur-university-act-1993", "27", "(5)"⟩, ⟨"tezpur-university-act-1993", "27", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"tezpur-university-act-1993", "30", "(3)"⟩, ⟨"tezpur-university-act-1993", "30", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"tezpur-university-act-1993", "32", "(4)"⟩, ⟨"tezpur-university-act-1993", "32", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"tezpur-university-act-1993", "33", "(2)"⟩, ⟨"tezpur-university-act-1993", "32", "(2)"⟩, "sub-sections (2), (3), (4) and (5) of section 32"⟩,
  ⟨⟨"tezpur-university-act-1993", "33", "(2)"⟩, ⟨"tezpur-university-act-1993", "32", "(3)"⟩, "sub-sections (2), (3), (4) and (5) of section 32"⟩,
  ⟨⟨"tezpur-university-act-1993", "33", "(2)"⟩, ⟨"tezpur-university-act-1993", "32", "(4)"⟩, "sub-sections (2), (3), (4) and (5) of section 32"⟩,
  ⟨⟨"tezpur-university-act-1993", "33", "(2)"⟩, ⟨"tezpur-university-act-1993", "32", "(5)"⟩, "sub-sections (2), (3), (4) and (5) of section 32"⟩,
  ⟨⟨"tezpur-university-act-1993", "43", "(d)"⟩, ⟨"tezpur-university-act-1993", "20", ""⟩, "section 20"⟩,
  ⟨⟨"tezpur-university-act-1993", "44", "(3)"⟩, ⟨"tezpur-university-act-1993", "4", ""⟩, "section 4"⟩,
  ⟨⟨"tezpur-university-act-1993", "44", "(3)(d)"⟩, ⟨"tezpur-university-act-1993", "27", ""⟩, "section 27"⟩,
  ⟨⟨"tezpur-university-act-1993", "44", "(1)"⟩, ⟨"tezpur-university-act-1993", "44", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"tezpur-university-act-1993", "44", "(2)"⟩, ⟨"tezpur-university-act-1993", "44", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"tezpur-university-act-1993", "44", "(2)"⟩, ⟨"tezpur-university-act-1993", "44", "(6)"⟩, "clause (6)"⟩,
  ⟨⟨"tezpur-university-act-1993", "44", "(1)(i)"⟩, ⟨"university-grants-commission-act-1956", "5", "(1)"⟩, "sub-section (1) of section 5 of the University Grants Commission Act, 1956"⟩,
  ⟨⟨"tezpur-university-act-1993", "44", "(5)"⟩, ⟨"tezpur-university-act-1993", "20", "(3)"⟩, "sub-section (3) of section 20"⟩,
  ⟨⟨"tezpur-university-act-1993", "45", "(4)"⟩, ⟨"tezpur-university-act-1993", "45", "(3)"⟩, "clause (3)"⟩,
  ⟨⟨"tezpur-university-act-1993", "45", "(3)"⟩, ⟨"tezpur-university-act-1993", "45", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"tezpur-university-act-1993", "45", "(6)"⟩, ⟨"tezpur-university-act-1993", "45", "(5)"⟩, "clause (5)"⟩,
  ⟨⟨"tezpur-university-act-1993", "45", "(2)"⟩, ⟨"tezpur-university-act-1993", "45", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"tezpur-university-act-1993", "45", "(4)"⟩, ⟨"tezpur-university-act-1993", "45", "(2)"⟩, "clause (2) or clause (3)"⟩,
  ⟨⟨"tezpur-university-act-1993", "45", "(5)"⟩, ⟨"tezpur-university-act-1993", "45", "(4)"⟩, "clause (4)"⟩,
  ⟨⟨"tezpur-university-act-1993", "45", "(1)"⟩, ⟨"tezpur-university-act-1993", "28", "(2)"⟩, "sub-section (2) of section 28"⟩,
  ⟨⟨"tezpur-university-act-1993", "45", "(2)"⟩, ⟨"tezpur-university-act-1993", "28", ""⟩, "section 28"⟩,
  ⟨⟨"tezpur-university-act-1993", "45", "(2)"⟩, ⟨"tezpur-university-act-1993", "28", "(1)(n)"⟩, "clause (n) of sub-section (1) thereof"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.TezpurUniversityAct1993
