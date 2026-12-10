import IndiaLaw.Corpus.R.IndustrialDisputesBankingAndInsuranceCompaniesAct1949

namespace IndiaLaw.Corpus.R.IndustrialDisputesBankingAndInsuranceCompaniesAct1949
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"industrial-disputes-banking-and-insurance-companies-act-1949", "5", "(2)"⟩, ⟨"industrial-disputes-banking-and-insurance-companies-act-1949", "5", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IndustrialDisputesBankingAndInsuranceCompaniesAct1949
