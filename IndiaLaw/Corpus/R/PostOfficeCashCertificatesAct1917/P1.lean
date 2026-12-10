import IndiaLaw.Corpus.R.PostOfficeCashCertificatesAct1917

namespace IndiaLaw.Corpus.R.PostOfficeCashCertificatesAct1917
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"post-office-cash-certificates-act-1917", "3", "(2)"⟩, ⟨"post-office-cash-certificates-act-1917", "3", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PostOfficeCashCertificatesAct1917
