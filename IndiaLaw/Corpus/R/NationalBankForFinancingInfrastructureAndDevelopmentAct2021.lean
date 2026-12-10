import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.InsuranceAct1938
import IndiaLaw.Corpus.A.NationalBankForFinancingInfrastructureAndDevelopmentAct2021
import IndiaLaw.Corpus.A.PensionFundRegulatoryAndDevelopmentAuthorityAct2013
import IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002

namespace IndiaLaw.Corpus.R.NationalBankForFinancingInfrastructureAndDevelopmentAct2021
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.InsuranceAct1938.index, IndiaLaw.Corpus.A.NationalBankForFinancingInfrastructureAndDevelopmentAct2021.index, IndiaLaw.Corpus.A.PensionFundRegulatoryAndDevelopmentAuthorityAct2013.index, IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"national-bank-for-financing-infrastructure-and-development-act-2021", "31", "(2)(d)"⟩, ⟨"national-bank-for-financing-infrastructure-and-development-act-2021", "6", "(3)"⟩, "sub-section (3)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-bank-for-financing-infrastructure-and-development-act-2021", "10", "(2)"⟩, ⟨"national-bank-for-financing-infrastructure-and-development-act-2021", "10", "(1)(d)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"national-bank-for-financing-infrastructure-and-development-act-2021", "10", "(2)"⟩, ⟨"national-bank-for-financing-infrastructure-and-development-act-2021", "10", "(1)(e)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"national-bank-for-financing-infrastructure-and-development-act-2021", "31", "(2)(f)"⟩, ⟨"national-bank-for-financing-infrastructure-and-development-act-2021", "18", "(3)/expl1"⟩, "the Explanation to sub-section (3) of section 18"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NationalBankForFinancingInfrastructureAndDevelopmentAct2021
