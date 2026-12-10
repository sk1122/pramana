import IndiaLaw.Corpus.R.ReserveBankTransferToPublicOwnershipAct1948

namespace IndiaLaw.Corpus.R.ReserveBankTransferToPublicOwnershipAct1948
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"reserve-bank-transfer-to-public-ownership-act-1948", "6", "(2)(a)"⟩, ⟨"reserve-bank-transfer-to-public-ownership-act-1948", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ReserveBankTransferToPublicOwnershipAct1948
