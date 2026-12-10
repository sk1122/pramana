import IndiaLaw.Corpus.R.SeawardArtilleryPracticeAct1949

namespace IndiaLaw.Corpus.R.SeawardArtilleryPracticeAct1949
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"seaward-artillery-practice-act-1949", "2", "(1)(a)"⟩, ⟨"seaward-artillery-practice-act-1949", "3", ""⟩, "section 3"⟩,
  ⟨⟨"seaward-artillery-practice-act-1949", "3", "(2)"⟩, ⟨"seaward-artillery-practice-act-1949", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"seaward-artillery-practice-act-1949", "3", "(3)"⟩, ⟨"seaward-artillery-practice-act-1949", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"seaward-artillery-practice-act-1949", "3", "(3)"⟩, ⟨"seaward-artillery-practice-act-1949", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"seaward-artillery-practice-act-1949", "3A", ""⟩, ⟨"seaward-artillery-practice-act-1949", "3", ""⟩, "section 3"⟩,
  ⟨⟨"seaward-artillery-practice-act-1949", "4", "(1)"⟩, ⟨"seaward-artillery-practice-act-1949", "3", "(1)"⟩, "sub-section (1) of section 3"⟩,
  ⟨⟨"seaward-artillery-practice-act-1949", "5", ""⟩, ⟨"seaward-artillery-practice-act-1949", "3", ""⟩, "section 3"⟩,
  ⟨⟨"seaward-artillery-practice-act-1949", "6", "(1)"⟩, ⟨"seaward-artillery-practice-act-1949", "5", ""⟩, "section 5"⟩,
  ⟨⟨"seaward-artillery-practice-act-1949", "6", "(2)"⟩, ⟨"seaward-artillery-practice-act-1949", "5", ""⟩, "section 5"⟩,
  ⟨⟨"seaward-artillery-practice-act-1949", "6", "(3)"⟩, ⟨"seaward-artillery-practice-act-1949", "6", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"seaward-artillery-practice-act-1949", "7", ""⟩, ⟨"seaward-artillery-practice-act-1949", "3", "(1)"⟩, "sub-section (1) of section 3"⟩,
  ⟨⟨"seaward-artillery-practice-act-1949", "8", "(2)(a)"⟩, ⟨"seaward-artillery-practice-act-1949", "3", ""⟩, "section 3"⟩,
  ⟨⟨"seaward-artillery-practice-act-1949", "8", "(2)(c)"⟩, ⟨"seaward-artillery-practice-act-1949", "6", "(3)"⟩, "sub-section (3) of section 6"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SeawardArtilleryPracticeAct1949
