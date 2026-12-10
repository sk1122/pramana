import IndiaLaw.Corpus.R.BanarasHinduUniversityAct1915

namespace IndiaLaw.Corpus.R.BanarasHinduUniversityAct1915
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"banaras-hindu-university-act-1915", "7", "(2)"⟩, ⟨"banaras-hindu-university-act-1915", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"banaras-hindu-university-act-1915", "7B", "(6)"⟩, ⟨"banaras-hindu-university-act-1915", "7B", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"banaras-hindu-university-act-1915", "12B", "(2)"⟩, ⟨"banaras-hindu-university-act-1915", "12B", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"banaras-hindu-university-act-1915", "13A", "(3)"⟩, ⟨"banaras-hindu-university-act-1915", "13A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"banaras-hindu-university-act-1915", "16B", "(4)"⟩, ⟨"banaras-hindu-university-act-1915", "16B", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"banaras-hindu-university-act-1915", "18", "(1)(l)"⟩, ⟨"banaras-hindu-university-act-1915", "15", "(1)"⟩, "sub-section (1) of section 15"⟩,
  ⟨⟨"banaras-hindu-university-act-1915", "18", "(1)(m)"⟩, ⟨"banaras-hindu-university-act-1915", "15", "(2)"⟩, "sub-section (2) of section 15"⟩,
  ⟨⟨"banaras-hindu-university-act-1915", "18", "(1)(m)"⟩, ⟨"banaras-hindu-university-act-1915", "7", ""⟩, "section (7)"⟩,
  ⟨⟨"banaras-hindu-university-act-1915", "18", "(4)"⟩, ⟨"banaras-hindu-university-act-1915", "18", "(3)"⟩, "sub-section (3)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.BanarasHinduUniversityAct1915
