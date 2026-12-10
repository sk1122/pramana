import IndiaLaw.Corpus.R.IndianTollsAct1851

namespace IndiaLaw.Corpus.R.IndianTollsAct1851
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"indian-tolls-act-1851", "2", ""⟩, ⟨"indian-tolls-act-1851", "2", ""⟩, "section 2"⟩,
  ⟨⟨"indian-tolls-act-1851", "4", ""⟩, ⟨"indian-tolls-act-1851", "4", ""⟩, "section 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IndianTollsAct1851
