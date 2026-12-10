import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.FactoringRegulationAct2011
import IndiaLaw.Corpus.A.InformationTechnologyAct2000
import IndiaLaw.Corpus.A.MicroSmallAndMediumEnterprisesDevelopmentAct2006
import IndiaLaw.Corpus.A.PaymentAndSettlementSystemsAct2007
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002
import IndiaLaw.Corpus.A.StateBankOfIndiaAct1955

namespace IndiaLaw.Corpus.R.FactoringRegulationAct2011
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.FactoringRegulationAct2011.index, IndiaLaw.Corpus.A.InformationTechnologyAct2000.index, IndiaLaw.Corpus.A.MicroSmallAndMediumEnterprisesDevelopmentAct2006.index, IndiaLaw.Corpus.A.PaymentAndSettlementSystemsAct2007.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002.index, IndiaLaw.Corpus.A.StateBankOfIndiaAct1955.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"factoring-regulation-act-2011", "2", "(i)"⟩, ⟨"reserve-bank-of-india-act-1934", "45", "(f)"⟩, "clause (f) of section 45"⟩,
  ⟨⟨"factoring-regulation-act-2011", "4", ""⟩, ⟨"reserve-bank-of-india-act-1934", "45", "(5)"⟩, "sub-section (5) of section 45"⟩,
  ⟨⟨"factoring-regulation-act-2011", "32", "(1)"⟩, ⟨"information-technology-act-2000", "2", "(1)(5)"⟩, "clause (5) of sub-section (1) of section 2 of the Information Technology Act, 2000"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.FactoringRegulationAct2011
