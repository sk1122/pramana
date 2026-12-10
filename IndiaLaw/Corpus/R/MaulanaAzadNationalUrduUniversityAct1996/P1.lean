import IndiaLaw.Corpus.R.MaulanaAzadNationalUrduUniversityAct1996

namespace IndiaLaw.Corpus.R.MaulanaAzadNationalUrduUniversityAct1996
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "8", "(4)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "8", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "8", "(5)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "8", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "26", "(2)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "26", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "26", "(2)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "25", "(j)"⟩, "clauses (j) and (k) of section 25"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "26", "(2)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "25", "(k)"⟩, "clauses (j) and (k) of section 25"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "26", "(5)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "26", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "29", "(2)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "29", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "31", "(4)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "31", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "32", "(2)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "31", "(2)"⟩, "sub-sections (2), (3), (4) and (5) of section 31"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "32", "(2)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "31", "(3)"⟩, "sub-sections (2), (3), (4) and (5) of section 31"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "32", "(2)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "31", "(4)"⟩, "sub-sections (2), (3), (4) and (5) of section 31"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "32", "(2)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "31", "(5)"⟩, "sub-sections (2), (3), (4) and (5) of section 31"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "43", "(3)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "26", ""⟩, "section 26"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "43", "(1)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "43", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "43", "(2)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "43", "(1)"⟩, "clause (1)"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "43", "(5)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "43", "(4)"⟩, "clause (4)"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "43", "(3)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "43", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "43", "(4)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "43", "(2)"⟩, "clause (2) or clause (3)"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "43", "(4)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "43", "(3)"⟩, "clause (2) or clause (3)"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "43", "(1)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "27", "(2)"⟩, "sub-section (2) of section 27"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "43", "(2)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "27", ""⟩, "section 27"⟩,
  ⟨⟨"maulana-azad-national-urdu-university-act-1996", "43", "(2)"⟩, ⟨"maulana-azad-national-urdu-university-act-1996", "27", "(1)(m)"⟩, "clause (m) of sub-section (1) thereof"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.MaulanaAzadNationalUrduUniversityAct1996
