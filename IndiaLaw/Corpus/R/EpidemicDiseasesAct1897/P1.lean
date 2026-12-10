import IndiaLaw.Corpus.R.EpidemicDiseasesAct1897

namespace IndiaLaw.Corpus.R.EpidemicDiseasesAct1897
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"epidemic-diseases-act-1897", "6", "(3)"⟩, ⟨"epidemic-diseases-act-1897", "6", "(1)"⟩, "sub-sections (1) and (2)"⟩,
  ⟨⟨"epidemic-diseases-act-1897", "6", "(3)"⟩, ⟨"epidemic-diseases-act-1897", "6", "(2)"⟩, "sub-sections (1) and (2)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.EpidemicDiseasesAct1897
