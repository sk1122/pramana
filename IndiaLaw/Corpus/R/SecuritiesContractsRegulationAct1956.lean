import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.CompanySecretariesAct1980
import IndiaLaw.Corpus.A.InsuranceAct1938
import IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019
import IndiaLaw.Corpus.A.PublicDebtAct1944
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992
import IndiaLaw.Corpus.A.SecuritiesContractsRegulationAct1956
import IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002
import IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005

namespace IndiaLaw.Corpus.R.SecuritiesContractsRegulationAct1956
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.CompanySecretariesAct1980.index, IndiaLaw.Corpus.A.InsuranceAct1938.index, IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019.index, IndiaLaw.Corpus.A.PublicDebtAct1944.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992.index, IndiaLaw.Corpus.A.SecuritiesContractsRegulationAct1956.index, IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002.index, IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"securities-contracts-regulation-act-1956", "2", "(bc)(i)"⟩, ⟨"securities-contracts-regulation-act-1956", "2", "(ac)(A)"⟩, "sub-clauses (A) and (B) of clause (ac)"⟩,
  ⟨⟨"securities-contracts-regulation-act-1956", "2", "(bc)(i)"⟩, ⟨"securities-contracts-regulation-act-1956", "2", "(ac)(B)"⟩, "sub-clauses (A) and (B) of clause (ac)"⟩,
  ⟨⟨"securities-contracts-regulation-act-1956", "17A", "(1)"⟩, ⟨"securities-contracts-regulation-act-1956", "2", "(h)(ie)"⟩, "sub-clause (ie) of clause (h) of section 2"⟩,
  ⟨⟨"securities-contracts-regulation-act-1956", "17A", "(2)"⟩, ⟨"securities-contracts-regulation-act-1956", "2", "(h)(ie)"⟩, "sub-clause (ie) of clause (h) of section 2"⟩,
  ⟨⟨"securities-contracts-regulation-act-1956", "17A", "(4)"⟩, ⟨"securities-contracts-regulation-act-1956", "2", "(h)(ie)"⟩, "sub-clause (ie) of clause (h) of section 2"⟩,
  ⟨⟨"securities-contracts-regulation-act-1956", "23L", "(1)"⟩, ⟨"securities-contracts-regulation-act-1956", "23", "(3)"⟩, "sub-section (3) of section 23"⟩,
  ⟨⟨"securities-contracts-regulation-act-1956", "32", "(ii)"⟩, ⟨"securities-contracts-regulation-act-1956", "32", "(11)"⟩, "clauses 11 and 12"⟩,
  ⟨⟨"securities-contracts-regulation-act-1956", "32", "(ii)"⟩, ⟨"securities-contracts-regulation-act-1956", "32", "(12)"⟩, "clauses 11 and 12"⟩,
  ⟨⟨"securities-contracts-regulation-act-1956", "32", "(ii)"⟩, ⟨"securities-contracts-regulation-act-1956", "32", "(6)"⟩, "clause 6"⟩,
  ⟨⟨"securities-contracts-regulation-act-1956", "32", "(ii)"⟩, ⟨"securities-contracts-regulation-act-1956", "32", "(18)"⟩, "clause 18"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.SecuritiesContractsRegulationAct1956
