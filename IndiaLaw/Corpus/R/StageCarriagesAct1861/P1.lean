import IndiaLaw.Corpus.R.StageCarriagesAct1861

namespace IndiaLaw.Corpus.R.StageCarriagesAct1861
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"stage-carriages-act-1861", "7", ""⟩, ⟨"stage-carriages-act-1861", "3", ""⟩, "section 3"⟩,
  ⟨⟨"stage-carriages-act-1861", "11", ""⟩, ⟨"stage-carriages-act-1861", "5", ""⟩, "section 5"⟩,
  ⟨⟨"stage-carriages-act-1861", "13", ""⟩, ⟨"stage-carriages-act-1861", "8", ""⟩, "section 8"⟩,
  ⟨⟨"stage-carriages-act-1861", "16", ""⟩, ⟨"stage-carriages-act-1861", "11", ""⟩, "section 11"⟩,
  ⟨⟨"stage-carriages-act-1861", "22", ""⟩, ⟨"stage-carriages-act-1861", "22", ""⟩, "Sections 22 and 23"⟩,
  ⟨⟨"stage-carriages-act-1861", "22", ""⟩, ⟨"stage-carriages-act-1861", "23", ""⟩, "Sections 22 and 23"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.StageCarriagesAct1861
