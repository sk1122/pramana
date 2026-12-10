import IndiaLaw.Corpus.R.DeoEstateAct

namespace IndiaLaw.Corpus.R.DeoEstateAct
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"deo-estate-act", "3", ""⟩, ⟨"deo-estate-act", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DeoEstateAct
