import IndiaLaw.Corpus.R.VicePresidentSPensionAct1997

namespace IndiaLaw.Corpus.R.VicePresidentSPensionAct1997
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"vice-president-s-pension-act-1997", "6", "(2)"⟩, ⟨"vice-president-s-pension-act-1997", "6", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.VicePresidentSPensionAct1997
