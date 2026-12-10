import IndiaLaw.Corpus.R.PowersOfAttorneyAct1882

namespace IndiaLaw.Corpus.R.PowersOfAttorneyAct1882
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"powers-of-attorney-act-1882", "4", "(a)"⟩, ⟨"powers-of-attorney-act-1882", "4", "(a)"⟩, "clauses (a), (b) and (c)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PowersOfAttorneyAct1882
