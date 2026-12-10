import IndiaLaw.Corpus.R.IndianStatisticalInstituteAct1959

namespace IndiaLaw.Corpus.R.IndianStatisticalInstituteAct1959
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"indian-statistical-institute-act-1959", "8", "(2)"⟩, ⟨"indian-statistical-institute-act-1959", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indian-statistical-institute-act-1959", "9", "(3)"⟩, ⟨"indian-statistical-institute-act-1959", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indian-statistical-institute-act-1959", "9", "(4)"⟩, ⟨"indian-statistical-institute-act-1959", "9", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"indian-statistical-institute-act-1959", "10", ""⟩, ⟨"indian-statistical-institute-act-1959", "8", ""⟩, "section 8 or section 9"⟩,
  ⟨⟨"indian-statistical-institute-act-1959", "10", ""⟩, ⟨"indian-statistical-institute-act-1959", "9", ""⟩, "section 8 or section 9"⟩,
  ⟨⟨"indian-statistical-institute-act-1959", "12", "(1)(i)"⟩, ⟨"indian-statistical-institute-act-1959", "9", "(4)"⟩, "sub-section (4) of section 9"⟩,
  ⟨⟨"indian-statistical-institute-act-1959", "12", "(1)(i)"⟩, ⟨"indian-statistical-institute-act-1959", "11", ""⟩, "section 11"⟩,
  ⟨⟨"indian-statistical-institute-act-1959", "12", "(1)(i)"⟩, ⟨"indian-statistical-institute-act-1959", "12", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"indian-statistical-institute-act-1959", "12", "(2)"⟩, ⟨"indian-statistical-institute-act-1959", "12", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indian-statistical-institute-act-1959", "12", "(3)"⟩, ⟨"indian-statistical-institute-act-1959", "12", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"indian-statistical-institute-act-1959", "12", "(3)(a)(ii)"⟩, ⟨"indian-statistical-institute-act-1959", "12", "(2)"⟩, "sub-section (2)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IndianStatisticalInstituteAct1959
