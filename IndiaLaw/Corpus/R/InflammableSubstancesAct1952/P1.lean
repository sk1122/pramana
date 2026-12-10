import IndiaLaw.Corpus.R.InflammableSubstancesAct1952

namespace IndiaLaw.Corpus.R.InflammableSubstancesAct1952
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"inflammable-substances-act-1952", "4", "(2)"⟩, ⟨"inflammable-substances-act-1952", "4", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.InflammableSubstancesAct1952
