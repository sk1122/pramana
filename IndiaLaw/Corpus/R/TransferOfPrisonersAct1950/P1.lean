import IndiaLaw.Corpus.R.TransferOfPrisonersAct1950

namespace IndiaLaw.Corpus.R.TransferOfPrisonersAct1950
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"transfer-of-prisoners-act-1950", "3", "(2)"⟩, ⟨"transfer-of-prisoners-act-1950", "3", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.TransferOfPrisonersAct1950
