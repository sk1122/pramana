import IndiaLaw.Corpus.R.PoliceAct1949

namespace IndiaLaw.Corpus.R.PoliceAct1949
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"police-act-1949", "2", ""⟩, ⟨"police-act-1949", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PoliceAct1949
