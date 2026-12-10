import IndiaLaw.Corpus.R.SouthAsianUniversityAct2008

namespace IndiaLaw.Corpus.R.SouthAsianUniversityAct2008
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"south-asian-university-act-2008", "2", "(i)"⟩, ⟨"south-asian-university-act-2008", "6", ""⟩, "section 6"⟩,
  ⟨⟨"south-asian-university-act-2008", "2", "(o)"⟩, ⟨"south-asian-university-act-2008", "12", ""⟩, "section 12"⟩,
  ⟨⟨"south-asian-university-act-2008", "2", "(x)"⟩, ⟨"south-asian-university-act-2008", "4", ""⟩, "section 4"⟩,
  ⟨⟨"south-asian-university-act-2008", "20", "(3)"⟩, ⟨"south-asian-university-act-2008", "20", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"south-asian-university-act-2008", "26", "(4)"⟩, ⟨"south-asian-university-act-2008", "26", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"south-asian-university-act-2008", "27", ""⟩, ⟨"south-asian-university-act-2008", "26", "(2)"⟩, "sub-sections (2), (3) and (4) of section 26"⟩,
  ⟨⟨"south-asian-university-act-2008", "27", ""⟩, ⟨"south-asian-university-act-2008", "26", "(3)"⟩, "sub-sections (2), (3) and (4) of section 26"⟩,
  ⟨⟨"south-asian-university-act-2008", "27", ""⟩, ⟨"south-asian-university-act-2008", "26", "(4)"⟩, "sub-sections (2), (3) and (4) of section 26"⟩,
  ⟨⟨"south-asian-university-act-2008", "32", "(2)"⟩, ⟨"south-asian-university-act-2008", "32", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"south-asian-university-act-2008", "32", "(2)"⟩, ⟨"south-asian-university-act-2008", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SouthAsianUniversityAct2008
