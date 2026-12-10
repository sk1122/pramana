import IndiaLaw.Corpus.R.PublicGamblingAct1867

namespace IndiaLaw.Corpus.R.PublicGamblingAct1867
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"public-gambling-act-1867", "2", ""⟩, ⟨"public-gambling-act-1867", "13", ""⟩, "Sections 13 and 17"⟩,
  ⟨⟨"public-gambling-act-1867", "2", ""⟩, ⟨"public-gambling-act-1867", "17", ""⟩, "Sections 13 and 17"⟩,
  ⟨⟨"public-gambling-act-1867", "14", ""⟩, ⟨"public-gambling-act-1867", "14", ""⟩, "section 14"⟩,
  ⟨⟨"public-gambling-act-1867", "14", "(ii)(a)"⟩, ⟨"public-gambling-act-1867", "3", ""⟩, "section 3 of that Act"⟩,
  ⟨⟨"public-gambling-act-1867", "14", "(ii)(a)"⟩, ⟨"police-act-1861", "34", ""⟩, "section 34 of the Police Act, 1861"⟩,
  ⟨⟨"public-gambling-act-1867", "15", ""⟩, ⟨"public-gambling-act-1867", "3", ""⟩, "section 3 or section 4"⟩,
  ⟨⟨"public-gambling-act-1867", "16", ""⟩, ⟨"public-gambling-act-1867", "3", ""⟩, "sections 3 and 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PublicGamblingAct1867
