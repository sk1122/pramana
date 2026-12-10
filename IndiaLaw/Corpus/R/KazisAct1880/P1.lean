import IndiaLaw.Corpus.R.KazisAct1880

namespace IndiaLaw.Corpus.R.KazisAct1880
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"kazis-act-1880", "4", ""⟩, ⟨"kazis-act-1880", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.KazisAct1880
