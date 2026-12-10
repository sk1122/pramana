import IndiaLaw.Corpus.R.ReligiousSocietiesAct1880

namespace IndiaLaw.Corpus.R.ReligiousSocietiesAct1880
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"religious-societies-act-1880", "3", ""⟩, ⟨"religious-societies-act-1880", "2", ""⟩, "section 2"⟩,
  ⟨⟨"religious-societies-act-1880", "9", ""⟩, ⟨"religious-societies-act-1880", "6", ""⟩, "sections 6 and 7"⟩,
  ⟨⟨"religious-societies-act-1880", "9", ""⟩, ⟨"religious-societies-act-1880", "7", ""⟩, "sections 6 and 7"⟩,
  ⟨⟨"religious-societies-act-1880", "9", ""⟩, ⟨"religious-societies-act-1880", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ReligiousSocietiesAct1880
