import IndiaLaw.Corpus.R.IndianNursingCouncilAct1947

namespace IndiaLaw.Corpus.R.IndianNursingCouncilAct1947
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"indian-nursing-council-act-1947", "2", "(b)"⟩, ⟨"indian-nursing-council-act-1947", "16", ""⟩, "section 16"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "4", ""⟩, ⟨"indian-nursing-council-act-1947", "3", ""⟩, "section 3"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "5", "(1)"⟩, ⟨"indian-nursing-council-act-1947", "3", "(1)"⟩, "sub-section (1) of section 3"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "8", "(2)(c)"⟩, ⟨"indian-nursing-council-act-1947", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "10", "(4)"⟩, ⟨"indian-nursing-council-act-1947", "14", ""⟩, "sections 14 and 15"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "10", "(4)"⟩, ⟨"indian-nursing-council-act-1947", "15", ""⟩, "sections 14 and 15"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "11", "(1)(c)"⟩, ⟨"indian-nursing-council-act-1947", "11", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "14", "(3)(a)"⟩, ⟨"indian-nursing-council-act-1947", "14", "(3)(a)"⟩, "clause (a) of that sub-section"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "15", "(1)"⟩, ⟨"indian-nursing-council-act-1947", "10", ""⟩, "section 10 or section 14"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "15", "(1)"⟩, ⟨"indian-nursing-council-act-1947", "14", ""⟩, "section 10 or section 14"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "15", "(2)"⟩, ⟨"indian-nursing-council-act-1947", "10", ""⟩, "section 10 or section 14"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "15", "(2)"⟩, ⟨"indian-nursing-council-act-1947", "14", ""⟩, "section 10 or section 14"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "16", "(1)(b)"⟩, ⟨"indian-nursing-council-act-1947", "5", "(2)"⟩, "sub-section (2) of section 5"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "16", "(1)(b)"⟩, ⟨"indian-nursing-council-act-1947", "8", "(2)(a)"⟩, "clause (a) of sub-section (2) of section 8"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "16", "(2)"⟩, ⟨"indian-nursing-council-act-1947", "5", "(2)"⟩, "sub-section (2) of section 5"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "16", "(3)"⟩, ⟨"indian-nursing-council-act-1947", "10", ""⟩, "sections 10 and 11"⟩,
  ⟨⟨"indian-nursing-council-act-1947", "16", "(3)"⟩, ⟨"indian-nursing-council-act-1947", "11", ""⟩, "sections 10 and 11"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IndianNursingCouncilAct1947
