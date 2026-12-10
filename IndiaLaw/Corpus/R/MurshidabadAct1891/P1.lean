import IndiaLaw.Corpus.R.MurshidabadAct1891

namespace IndiaLaw.Corpus.R.MurshidabadAct1891
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"murshidabad-act-1891", "3", "(2)"⟩, ⟨"murshidabad-act-1891", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"murshidabad-act-1891", "5", ""⟩, ⟨"murshidabad-act-1891", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.MurshidabadAct1891
