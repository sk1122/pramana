import IndiaLaw.Corpus.R.CompaniesDonationsToNationalFundsAct1951

namespace IndiaLaw.Corpus.R.CompaniesDonationsToNationalFundsAct1951
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"companies-donations-to-national-funds-act-1951", "2", "(a)"⟩, ⟨"companies-donations-to-national-funds-act-1951", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CompaniesDonationsToNationalFundsAct1951
