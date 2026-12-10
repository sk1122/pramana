import IndiaLaw.Corpus.R.MadrasCityCivilCourtAct1892

namespace IndiaLaw.Corpus.R.MadrasCityCivilCourtAct1892
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"madras-city-civil-court-act-1892", "7", "(4)"⟩, ⟨"madras-city-civil-court-act-1892", "7", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"madras-city-civil-court-act-1892", "9", ""⟩, ⟨"madras-city-civil-court-act-1892", "7", ""⟩, "section 7"⟩,
  ⟨⟨"madras-city-civil-court-act-1892", "14", ""⟩, ⟨"madras-city-civil-court-act-1892", "13", ""⟩, "section 13"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.MadrasCityCivilCourtAct1892
