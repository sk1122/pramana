import IndiaLaw.Corpus.R.UsuriousLoansAct1918

namespace IndiaLaw.Corpus.R.UsuriousLoansAct1918
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"usurious-loans-act-1918", "3", "(4)"⟩, ⟨"transfer-of-property-act-1882", "4", ""⟩, "section 4 of the Transfer of Property Act, 1882"⟩,
  ⟨⟨"usurious-loans-act-1918", "4", ""⟩, ⟨"usurious-loans-act-1918", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.UsuriousLoansAct1918
