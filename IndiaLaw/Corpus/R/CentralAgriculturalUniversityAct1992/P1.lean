import IndiaLaw.Corpus.R.CentralAgriculturalUniversityAct1992

namespace IndiaLaw.Corpus.R.CentralAgriculturalUniversityAct1992
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"central-agricultural-university-act-1992", "8", "(2)"⟩, ⟨"central-agricultural-university-act-1992", "8", "(3)"⟩, "sub-sections (3) and (4)"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "8", "(2)"⟩, ⟨"central-agricultural-university-act-1992", "8", "(4)"⟩, "sub-sections (3) and (4)"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "8", "(4)"⟩, ⟨"central-agricultural-university-act-1992", "8", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "26", "(2)"⟩, ⟨"central-agricultural-university-act-1992", "26", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "26", "(5)"⟩, ⟨"central-agricultural-university-act-1992", "26", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "29", "(3)"⟩, ⟨"central-agricultural-university-act-1992", "29", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "31", "(4)"⟩, ⟨"central-agricultural-university-act-1992", "31", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "32", "(2)"⟩, ⟨"central-agricultural-university-act-1992", "31", "(2)"⟩, "sub-sections (2), (3), (4) and (5) of section 31"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "32", "(2)"⟩, ⟨"central-agricultural-university-act-1992", "31", "(3)"⟩, "sub-sections (2), (3), (4) and (5) of section 31"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "32", "(2)"⟩, ⟨"central-agricultural-university-act-1992", "31", "(4)"⟩, "sub-sections (2), (3), (4) and (5) of section 31"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "32", "(2)"⟩, ⟨"central-agricultural-university-act-1992", "31", "(5)"⟩, "sub-sections (2), (3), (4) and (5) of section 31"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "43", "(3)"⟩, ⟨"central-agricultural-university-act-1992", "26", ""⟩, "section 26"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "43", "(1)"⟩, ⟨"central-agricultural-university-act-1992", "43", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "43", "(2)"⟩, ⟨"central-agricultural-university-act-1992", "43", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "43", "(3)"⟩, ⟨"central-agricultural-university-act-1992", "43", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "43", "(6)"⟩, ⟨"central-agricultural-university-act-1992", "43", "(5)"⟩, "clause (5)"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "43", "(1)"⟩, ⟨"central-agricultural-university-act-1992", "16", ""⟩, "section 16"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "43", "(4)"⟩, ⟨"central-agricultural-university-act-1992", "43", "(2)"⟩, "clause (2) or clause (3)"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "43", "(4)"⟩, ⟨"central-agricultural-university-act-1992", "43", "(3)"⟩, "clause (2) or clause (3)"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "43", "(5)"⟩, ⟨"central-agricultural-university-act-1992", "43", "(4)"⟩, "clause (4)"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "43", "(1)"⟩, ⟨"central-agricultural-university-act-1992", "27", "(2)"⟩, "sub-section (2) of section 27"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "43", "(2)"⟩, ⟨"central-agricultural-university-act-1992", "27", ""⟩, "section 27"⟩,
  ⟨⟨"central-agricultural-university-act-1992", "43", "(2)"⟩, ⟨"central-agricultural-university-act-1992", "27", "(1)(n)"⟩, "clause (n) of sub-section (1) thereof"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CentralAgriculturalUniversityAct1992
