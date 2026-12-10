import IndiaLaw.Corpus.R.BengalMilitaryPoliceAct1892

namespace IndiaLaw.Corpus.R.BengalMilitaryPoliceAct1892
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"bengal-military-police-act-1892", "13", ""⟩, ⟨"bengal-military-police-act-1892", "2", ""⟩, "sections 2 and 3"⟩,
  ⟨⟨"bengal-military-police-act-1892", "13", ""⟩, ⟨"bengal-military-police-act-1892", "3", ""⟩, "sections 2 and 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.BengalMilitaryPoliceAct1892
