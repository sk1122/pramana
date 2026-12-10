import IndiaLaw.Corpus.R.NagalandUniversityAct1989

namespace IndiaLaw.Corpus.R.NagalandUniversityAct1989
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"nagaland-university-act-1989", "9", "(4)"⟩, ⟨"nagaland-university-act-1989", "9", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"nagaland-university-act-1989", "9", "(5)"⟩, ⟨"nagaland-university-act-1989", "9", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"nagaland-university-act-1989", "28", "(2)"⟩, ⟨"nagaland-university-act-1989", "28", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"nagaland-university-act-1989", "28", "(5)"⟩, ⟨"nagaland-university-act-1989", "28", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"nagaland-university-act-1989", "31", "(3)"⟩, ⟨"nagaland-university-act-1989", "31", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"nagaland-university-act-1989", "33", "(2)"⟩, ⟨"nagaland-university-act-1989", "33", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"nagaland-university-act-1989", "34", "(4)"⟩, ⟨"nagaland-university-act-1989", "34", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"nagaland-university-act-1989", "35", "(2)"⟩, ⟨"nagaland-university-act-1989", "34", "(2)"⟩, "sub-sections (2), (3), (4) and (5) of section 34"⟩,
  ⟨⟨"nagaland-university-act-1989", "35", "(2)"⟩, ⟨"nagaland-university-act-1989", "34", "(3)"⟩, "sub-sections (2), (3), (4) and (5) of section 34"⟩,
  ⟨⟨"nagaland-university-act-1989", "35", "(2)"⟩, ⟨"nagaland-university-act-1989", "34", "(4)"⟩, "sub-sections (2), (3), (4) and (5) of section 34"⟩,
  ⟨⟨"nagaland-university-act-1989", "35", "(2)"⟩, ⟨"nagaland-university-act-1989", "34", "(5)"⟩, "sub-sections (2), (3), (4) and (5) of section 34"⟩,
  ⟨⟨"nagaland-university-act-1989", "45", "(e)"⟩, ⟨"nagaland-university-act-1989", "23", ""⟩, "section 23"⟩,
  ⟨⟨"nagaland-university-act-1989", "48", ""⟩, ⟨"nagaland-university-act-1989", "28", ""⟩, "section 28"⟩,
  ⟨⟨"nagaland-university-act-1989", "48", "(1)"⟩, ⟨"nagaland-university-act-1989", "48", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"nagaland-university-act-1989", "48", "(2)"⟩, ⟨"nagaland-university-act-1989", "48", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"nagaland-university-act-1989", "48", "(2)"⟩, ⟨"nagaland-university-act-1989", "48", "(6)"⟩, "clause (6)"⟩,
  ⟨⟨"nagaland-university-act-1989", "48", "(3)"⟩, ⟨"nagaland-university-act-1989", "48", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"nagaland-university-act-1989", "48", "(4)"⟩, ⟨"nagaland-university-act-1989", "48", "(3)"⟩, "clause (3)"⟩,
  ⟨⟨"nagaland-university-act-1989", "48", "(7)(i)"⟩, ⟨"nagaland-university-act-1989", "48", "(7)(ii)"⟩, "sub-clause (ii)"⟩,
  ⟨⟨"nagaland-university-act-1989", "48", "(6)"⟩, ⟨"nagaland-university-act-1989", "48", "(5)"⟩, "clause (5)"⟩,
  ⟨⟨"nagaland-university-act-1989", "48", "(4)"⟩, ⟨"nagaland-university-act-1989", "48", "(2)"⟩, "clause (2) or clause (3)"⟩,
  ⟨⟨"nagaland-university-act-1989", "48", "(5)"⟩, ⟨"nagaland-university-act-1989", "48", "(4)"⟩, "clause (4)"⟩,
  ⟨⟨"nagaland-university-act-1989", "48", "(7)"⟩, ⟨"nagaland-university-act-1989", "48", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"nagaland-university-act-1989", "48", "(1)"⟩, ⟨"nagaland-university-act-1989", "29", "(2)"⟩, "sub-section (2) of section 29"⟩,
  ⟨⟨"nagaland-university-act-1989", "48", "(2)"⟩, ⟨"nagaland-university-act-1989", "29", ""⟩, "section 29"⟩,
  ⟨⟨"nagaland-university-act-1989", "48", "(2)"⟩, ⟨"nagaland-university-act-1989", "29", "(1)(n)"⟩, "clause (n) of sub-section (1) thereof"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NagalandUniversityAct1989
