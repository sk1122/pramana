import IndiaLaw.Corpus.R.TerroristAffectedAreasSpecialCourtsAct1984

namespace IndiaLaw.Corpus.R.TerroristAffectedAreasSpecialCourtsAct1984
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "2", "(1)(c)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "3", "(1)"⟩, "sub-section (1) of section 3"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "2", "(1)(e)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "9", ""⟩, "section 9"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "2", "(1)(g)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "4", ""⟩, "section 4"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "2", "(1)(i)(i)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "3", ""⟩, "section 3"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "3", "(2)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "4", "(2)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "7", "(1)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "3", "(2)"⟩, "sub-section (2) of section 3"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "7", "(1)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "3", "(1)"⟩, "sub-section (1) of that section"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "7", "(2)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "7", "(2)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "4", "(2)"⟩, "sub-section (2) of section 4"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "7", "(3)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "7", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "12", "(3)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "12", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "12", "(4)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "12", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "15", "(2)(a)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "15", "(1)"⟩, "sub-section (1) thereof"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "15", "(2)(b)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "15", "(2)"⟩, "sub-section (2) thereof"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "15", "(6)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "15", "(5)"⟩, "sub-section (5)"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "16", "(2)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "16", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "17", ""⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "4", "(2)"⟩, "sub-section (2) of section 4"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "17", ""⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "7", "(2)"⟩, "sub-section (2) of section 7"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "19", "(2)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "19", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "20", "(1)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "20", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "20", "(2)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "20", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "21", "(2)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "2", ""⟩, "section 2"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "21", "(2)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "4", ""⟩, "sections 4 and 5"⟩,
  ⟨⟨"terrorist-affected-areas-special-courts-act-1984", "21", "(2)"⟩, ⟨"terrorist-affected-areas-special-courts-act-1984", "5", ""⟩, "sections 4 and 5"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.TerroristAffectedAreasSpecialCourtsAct1984
