import IndiaLaw.Corpus.R.AssamUniversityAct1989

namespace IndiaLaw.Corpus.R.AssamUniversityAct1989
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"assam-university-act-1989", "8", "(4)"⟩, ⟨"assam-university-act-1989", "8", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"assam-university-act-1989", "8", "(5)"⟩, ⟨"assam-university-act-1989", "8", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"assam-university-act-1989", "27", "(2)"⟩, ⟨"assam-university-act-1989", "27", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"assam-university-act-1989", "27", "(5)"⟩, ⟨"assam-university-act-1989", "27", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"assam-university-act-1989", "30", "(3)"⟩, ⟨"assam-university-act-1989", "30", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"assam-university-act-1989", "32", "(4)"⟩, ⟨"assam-university-act-1989", "32", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"assam-university-act-1989", "33", "(2)"⟩, ⟨"assam-university-act-1989", "32", "(2)"⟩, "sub-sections (2), (3), (4) and (5) of section 32"⟩,
  ⟨⟨"assam-university-act-1989", "33", "(2)"⟩, ⟨"assam-university-act-1989", "32", "(3)"⟩, "sub-sections (2), (3), (4) and (5) of section 32"⟩,
  ⟨⟨"assam-university-act-1989", "33", "(2)"⟩, ⟨"assam-university-act-1989", "32", "(4)"⟩, "sub-sections (2), (3), (4) and (5) of section 32"⟩,
  ⟨⟨"assam-university-act-1989", "33", "(2)"⟩, ⟨"assam-university-act-1989", "32", "(5)"⟩, "sub-sections (2), (3), (4) and (5) of section 32"⟩,
  ⟨⟨"assam-university-act-1989", "45", "(3)"⟩, ⟨"assam-university-act-1989", "27", ""⟩, "section 27"⟩,
  ⟨⟨"assam-university-act-1989", "45", "(1)"⟩, ⟨"assam-university-act-1989", "45", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"assam-university-act-1989", "45", "(2)"⟩, ⟨"assam-university-act-1989", "45", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"assam-university-act-1989", "45", "(2)"⟩, ⟨"assam-university-act-1989", "45", "(6)"⟩, "clause (6)"⟩,
  ⟨⟨"assam-university-act-1989", "45", "(3)"⟩, ⟨"assam-university-act-1989", "45", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"assam-university-act-1989", "45", "(4)"⟩, ⟨"assam-university-act-1989", "45", "(3)"⟩, "clause (3)"⟩,
  ⟨⟨"assam-university-act-1989", "45", "(7)(i)"⟩, ⟨"assam-university-act-1989", "45", "(7)(ii)"⟩, "sub-clause (ii)"⟩,
  ⟨⟨"assam-university-act-1989", "45", "(6)"⟩, ⟨"assam-university-act-1989", "45", "(5)"⟩, "clause (5)"⟩,
  ⟨⟨"assam-university-act-1989", "45", "(4)"⟩, ⟨"assam-university-act-1989", "45", "(2)"⟩, "clause (2) or clause (3)"⟩,
  ⟨⟨"assam-university-act-1989", "45", "(5)"⟩, ⟨"assam-university-act-1989", "45", "(4)"⟩, "clause (4)"⟩,
  ⟨⟨"assam-university-act-1989", "45", "(7)"⟩, ⟨"assam-university-act-1989", "45", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"assam-university-act-1989", "45", "(1)"⟩, ⟨"assam-university-act-1989", "28", "(2)"⟩, "sub-section (2) of section 28"⟩,
  ⟨⟨"assam-university-act-1989", "45", "(2)"⟩, ⟨"assam-university-act-1989", "28", ""⟩, "section 28"⟩,
  ⟨⟨"assam-university-act-1989", "45", "(2)"⟩, ⟨"assam-university-act-1989", "28", "(1)(n)"⟩, "clause (n) of sub-section (1) thereof"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.AssamUniversityAct1989
