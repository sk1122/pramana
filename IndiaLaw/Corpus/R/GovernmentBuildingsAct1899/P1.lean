import IndiaLaw.Corpus.R.GovernmentBuildingsAct1899

namespace IndiaLaw.Corpus.R.GovernmentBuildingsAct1899
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"government-buildings-act-1899", "4", "(2)"⟩, ⟨"government-buildings-act-1899", "3", ""⟩, "section (3)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.GovernmentBuildingsAct1899
