import IndiaLaw.Corpus.R.PunjabDisturbedAreasAct1983

namespace IndiaLaw.Corpus.R.PunjabDisturbedAreasAct1983
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"punjab-disturbed-areas-act-1983", "2", ""⟩, ⟨"punjab-disturbed-areas-act-1983", "3", ""⟩, "section 3"⟩,
  ⟨⟨"punjab-disturbed-areas-act-1983", "6", ""⟩, ⟨"punjab-disturbed-areas-act-1983", "4", ""⟩, "sections 4 and 5"⟩,
  ⟨⟨"punjab-disturbed-areas-act-1983", "6", ""⟩, ⟨"punjab-disturbed-areas-act-1983", "5", ""⟩, "sections 4 and 5"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PunjabDisturbedAreasAct1983
