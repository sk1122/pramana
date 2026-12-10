import IndiaLaw.Corpus.R.FamilyCourtsAct1984

namespace IndiaLaw.Corpus.R.FamilyCourtsAct1984
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"family-courts-act-1984", "2", "(d)"⟩, ⟨"family-courts-act-1984", "3", ""⟩, "section 3"⟩,
  ⟨⟨"family-courts-act-1984", "6", "(2)"⟩, ⟨"family-courts-act-1984", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"family-courts-act-1984", "8", "(a)"⟩, ⟨"family-courts-act-1984", "7", "(1)"⟩, "sub-section (1) of section 7"⟩,
  ⟨⟨"family-courts-act-1984", "9", "(3)"⟩, ⟨"family-courts-act-1984", "9", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"family-courts-act-1984", "10", "(3)"⟩, ⟨"family-courts-act-1984", "10", "(1)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"family-courts-act-1984", "10", "(3)"⟩, ⟨"family-courts-act-1984", "10", "(2)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"family-courts-act-1984", "19", "(1)"⟩, ⟨"family-courts-act-1984", "19", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"family-courts-act-1984", "23", "(2)"⟩, ⟨"family-courts-act-1984", "23", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"family-courts-act-1984", "23", "(2)(a)"⟩, ⟨"family-courts-act-1984", "4", "(6)"⟩, "sub-section (6) of section 4"⟩,
  ⟨⟨"family-courts-act-1984", "23", "(2)(a)"⟩, ⟨"family-courts-act-1984", "6", ""⟩, "section 6"⟩,
  ⟨⟨"family-courts-act-1984", "23", "(2)(c)"⟩, ⟨"family-courts-act-1984", "12", ""⟩, "section 12"⟩,
  ⟨⟨"family-courts-act-1984", "23", "(2)(d)"⟩, ⟨"family-courts-act-1984", "13", ""⟩, "section 13"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.FamilyCourtsAct1984
