import IndiaLaw.Corpus.R.DisturbedAreasSpecialCourtsAct1976

namespace IndiaLaw.Corpus.R.DisturbedAreasSpecialCourtsAct1976
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"disturbed-areas-special-courts-act-1976", "2", "(b)"⟩, ⟨"disturbed-areas-special-courts-act-1976", "3", ""⟩, "section 3"⟩,
  ⟨⟨"disturbed-areas-special-courts-act-1976", "2", "(c)"⟩, ⟨"disturbed-areas-special-courts-act-1976", "3", ""⟩, "section 3"⟩,
  ⟨⟨"disturbed-areas-special-courts-act-1976", "2", "(d)"⟩, ⟨"disturbed-areas-special-courts-act-1976", "3", ""⟩, "section 3"⟩,
  ⟨⟨"disturbed-areas-special-courts-act-1976", "2", "(e)"⟩, ⟨"disturbed-areas-special-courts-act-1976", "4", ""⟩, "section 4"⟩,
  ⟨⟨"disturbed-areas-special-courts-act-1976", "3", "(2)"⟩, ⟨"disturbed-areas-special-courts-act-1976", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"disturbed-areas-special-courts-act-1976", "3", "(2)(a)"⟩, ⟨"disturbed-areas-special-courts-act-1976", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"disturbed-areas-special-courts-act-1976", "3", "(2)(a)"⟩, ⟨"disturbed-areas-special-courts-act-1976", "3", ""⟩, "section 3"⟩,
  ⟨⟨"disturbed-areas-special-courts-act-1976", "4", "(4)"⟩, ⟨"disturbed-areas-special-courts-act-1976", "4", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"disturbed-areas-special-courts-act-1976", "9", "(2)"⟩, ⟨"disturbed-areas-special-courts-act-1976", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"disturbed-areas-special-courts-act-1976", "10", "(2)"⟩, ⟨"disturbed-areas-special-courts-act-1976", "10", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"disturbed-areas-special-courts-act-1976", "10", "(2)"⟩, ⟨"disturbed-areas-special-courts-act-1976", "2", ""⟩, "section 2"⟩,
  ⟨⟨"disturbed-areas-special-courts-act-1976", "10", "(2)"⟩, ⟨"disturbed-areas-special-courts-act-1976", "6", ""⟩, "Sections 6"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DisturbedAreasSpecialCourtsAct1976
