import IndiaLaw.Corpus.R.PublicFinancialInstitutionsObligationAsToFidelityAndSecrecyAct1983

namespace IndiaLaw.Corpus.R.PublicFinancialInstitutionsObligationAsToFidelityAndSecrecyAct1983
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"public-financial-institutions-obligation-as-to-fidelity-and-secrecy-act-1983", "3", "(1)"⟩, ⟨"public-financial-institutions-obligation-as-to-fidelity-and-secrecy-act-1983", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"public-financial-institutions-obligation-as-to-fidelity-and-secrecy-act-1983", "3", "(2)(a)"⟩, ⟨"state-bank-of-india-act-1955", "3", ""⟩, "section 3 of the State Bank of India Act, 1955"⟩,
  ⟨⟨"public-financial-institutions-obligation-as-to-fidelity-and-secrecy-act-1983", "3", "(2)(a)"⟩, ⟨"reserve-bank-of-india-act-1934", "45A", "(c)"⟩, "clause (c) of section 45A of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"public-financial-institutions-obligation-as-to-fidelity-and-secrecy-act-1983", "4", "(a)"⟩, ⟨"public-financial-institutions-obligation-as-to-fidelity-and-secrecy-act-1983", "4", ""⟩, "section 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PublicFinancialInstitutionsObligationAsToFidelityAndSecrecyAct1983
