import IndiaLaw.Corpus.R.PondicherryUniversityAct1985

namespace IndiaLaw.Corpus.R.PondicherryUniversityAct1985
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"pondicherry-university-act-1985", "2", "(h)"⟩, ⟨"pondicherry-university-act-1985", "11", "(3)"⟩, "clauses (3), (4) and (5) of section 11"⟩,
  ⟨⟨"pondicherry-university-act-1985", "2", "(h)"⟩, ⟨"pondicherry-university-act-1985", "11", "(4)"⟩, "clauses (3), (4) and (5) of section 11"⟩,
  ⟨⟨"pondicherry-university-act-1985", "2", "(h)"⟩, ⟨"pondicherry-university-act-1985", "11", "(5)"⟩, "clauses (3), (4) and (5) of section 11"⟩,
  ⟨⟨"pondicherry-university-act-1985", "9", "(4)"⟩, ⟨"pondicherry-university-act-1985", "9", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"pondicherry-university-act-1985", "26", "(2)"⟩, ⟨"pondicherry-university-act-1985", "26", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"pondicherry-university-act-1985", "26", "(5)"⟩, ⟨"pondicherry-university-act-1985", "26", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"pondicherry-university-act-1985", "29", "(3)"⟩, ⟨"pondicherry-university-act-1985", "29", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"pondicherry-university-act-1985", "32", "(2)"⟩, ⟨"pondicherry-university-act-1985", "31", "(2)"⟩, "sub-section (2) of section 31"⟩,
  ⟨⟨"pondicherry-university-act-1985", "42", "(d)"⟩, ⟨"pondicherry-university-act-1985", "23", ""⟩, "section 23"⟩,
  ⟨⟨"pondicherry-university-act-1985", "44", "(2)"⟩, ⟨"pondicherry-university-act-1985", "26", ""⟩, "section 26"⟩,
  ⟨⟨"pondicherry-university-act-1985", "44", "(3)"⟩, ⟨"pondicherry-university-act-1985", "44", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"pondicherry-university-act-1985", "45", "(6)"⟩, ⟨"pondicherry-university-act-1985", "45", "(6)"⟩, "sub-section (6)"⟩,
  ⟨⟨"pondicherry-university-act-1985", "52", "(6)"⟩, ⟨"pondicherry-university-act-1985", "52", "(5)"⟩, "clause (5)"⟩,
  ⟨⟨"pondicherry-university-act-1985", "55", "(2)"⟩, ⟨"pondicherry-university-act-1985", "55", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"pondicherry-university-act-1985", "56", "(4)"⟩, ⟨"pondicherry-university-act-1985", "56", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"pondicherry-university-act-1985", "56", "(4)"⟩, ⟨"pondicherry-university-act-1985", "56", "(3)"⟩, "clause (3)"⟩,
  ⟨⟨"pondicherry-university-act-1985", "57", "(2)"⟩, ⟨"pondicherry-university-act-1985", "57", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"pondicherry-university-act-1985", "57", "(3)"⟩, ⟨"pondicherry-university-act-1985", "57", "(1)(c)"⟩, "sub-clause (c) or sub-clause (d) of clause (1)"⟩,
  ⟨⟨"pondicherry-university-act-1985", "57", "(3)"⟩, ⟨"pondicherry-university-act-1985", "57", "(1)(d)"⟩, "sub-clause (c) or sub-clause (d) of clause (1)"⟩,
  ⟨⟨"pondicherry-university-act-1985", "60", "(5)"⟩, ⟨"pondicherry-university-act-1985", "60", "(4)"⟩, "clause (4)"⟩,
  ⟨⟨"pondicherry-university-act-1985", "62", "(3)"⟩, ⟨"pondicherry-university-act-1985", "62", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"pondicherry-university-act-1985", "62", "(6)"⟩, ⟨"pondicherry-university-act-1985", "62", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"pondicherry-university-act-1985", "66", "(2)"⟩, ⟨"pondicherry-university-act-1985", "66", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"pondicherry-university-act-1985", "71", "(1)"⟩, ⟨"pondicherry-university-act-1985", "27", "(2)"⟩, "sub-section (2) of section 27"⟩,
  ⟨⟨"pondicherry-university-act-1985", "71", "(2)"⟩, ⟨"pondicherry-university-act-1985", "27", ""⟩, "section 27"⟩,
  ⟨⟨"pondicherry-university-act-1985", "71", "(2)"⟩, ⟨"pondicherry-university-act-1985", "27", "(1)(n)"⟩, "clause (n) of sub-section (1) thereof"⟩,
  ⟨⟨"pondicherry-university-act-1985", "71", "(3)"⟩, ⟨"pondicherry-university-act-1985", "71", "(2)"⟩, "clause (2)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PondicherryUniversityAct1985
