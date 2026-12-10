import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.BanningOfUnregulatedDepositSchemesAct2019
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.DelhiSpecialPoliceEstablishmentAct1946
import IndiaLaw.Corpus.A.InsuranceAct1938
import IndiaLaw.Corpus.A.LimitedLiabilityPartnershipAct2008
import IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992
import IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002

namespace IndiaLaw.Corpus.R.BanningOfUnregulatedDepositSchemesAct2019
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.BanningOfUnregulatedDepositSchemesAct2019.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.DelhiSpecialPoliceEstablishmentAct1946.index, IndiaLaw.Corpus.A.InsuranceAct1938.index, IndiaLaw.Corpus.A.LimitedLiabilityPartnershipAct2008.index, IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1951.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992.index, IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"banning-of-unregulated-deposit-schemes-act-2019", "2", "(4)(b)"⟩, ⟨"reserve-bank-of-india-act-1934", "45", "(f)"⟩, "clause (f) of section 45"⟩,
  ⟨⟨"banning-of-unregulated-deposit-schemes-act-2019", "2", "(17)"⟩, ⟨"banning-of-unregulated-deposit-schemes-act-2019", "2", "(iii)"⟩, "sub-clause (iii)"⟩,
  ⟨⟨"banning-of-unregulated-deposit-schemes-act-2019", "15", "(3)(a)"⟩, ⟨"banning-of-unregulated-deposit-schemes-act-2019", "15", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"banning-of-unregulated-deposit-schemes-act-2019", "38", "(2)(d)"⟩, ⟨"banning-of-unregulated-deposit-schemes-act-2019", "7", "(4)(f)"⟩, "clause (f) of sub-section (4) of section 7"⟩,
  ⟨⟨"banning-of-unregulated-deposit-schemes-act-2019", "44", "(2)"⟩, ⟨"reserve-bank-of-india-act-1934", "45", "(f)"⟩, "clause (f) of section 45"⟩,
  ⟨⟨"banning-of-unregulated-deposit-schemes-act-2019", "44", "(2)"⟩, ⟨"companies-act-2013", "406", ""⟩, "section 406 of the Companies Act, 2013"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.BanningOfUnregulatedDepositSchemesAct2019
