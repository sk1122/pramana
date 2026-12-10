import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.InformationTechnologyAct2000
import IndiaLaw.Corpus.A.InsolvencyAndBankruptcyCode2016
import IndiaLaw.Corpus.A.RecoveryOfDebtsAndBankruptcyAct1993
import IndiaLaw.Corpus.A.RegionalRuralBanksAct1976
import IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002
import IndiaLaw.Corpus.A.StateBankOfIndiaAct1955
import IndiaLaw.Corpus.A.TransferOfPropertyAct1882

namespace IndiaLaw.Corpus.R.RecoveryOfDebtsAndBankruptcyAct1993
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.InformationTechnologyAct2000.index, IndiaLaw.Corpus.A.InsolvencyAndBankruptcyCode2016.index, IndiaLaw.Corpus.A.RecoveryOfDebtsAndBankruptcyAct1993.index, IndiaLaw.Corpus.A.RegionalRuralBanksAct1976.index, IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002.index, IndiaLaw.Corpus.A.StateBankOfIndiaAct1955.index, IndiaLaw.Corpus.A.TransferOfPropertyAct1882.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"recovery-of-debts-and-bankruptcy-act-1993", "19", "(10A)"⟩, ⟨"companies-act-2013", "2", "(5)"⟩, "sub-section (5)"⟩,
  ⟨⟨"recovery-of-debts-and-bankruptcy-act-1993", "19", "(15)"⟩, ⟨"companies-act-2013", "2", "(13)"⟩, "sub-section (13)"⟩,
  ⟨⟨"recovery-of-debts-and-bankruptcy-act-1993", "19", "(16)"⟩, ⟨"companies-act-2013", "2", "(13)"⟩, "sub-section (13)"⟩,
  ⟨⟨"recovery-of-debts-and-bankruptcy-act-1993", "19", "(17)"⟩, ⟨"companies-act-2013", "2", "(12)"⟩, "sub-sections (12), (13) and (18)"⟩,
  ⟨⟨"recovery-of-debts-and-bankruptcy-act-1993", "19", "(17)"⟩, ⟨"companies-act-2013", "2", "(13)"⟩, "sub-sections (12), (13) and (18)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"recovery-of-debts-and-bankruptcy-act-1993", "19", "(4)(ii)"⟩, ⟨"recovery-of-debts-and-bankruptcy-act-1993", "19", "(3A)(c)"⟩, "clause (c) of sub-section (3A)"⟩,
  ⟨⟨"recovery-of-debts-and-bankruptcy-act-1993", "19", "(19)"⟩, ⟨"companies-act-2013", "326", ""⟩, "section 326 of the Companies Act, 2013"⟩,
  ⟨⟨"recovery-of-debts-and-bankruptcy-act-1993", "36", "(2)(ccb)"⟩, ⟨"recovery-of-debts-and-bankruptcy-act-1993", "19", "(21)"⟩, "sub-section (21) of section 19"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.RecoveryOfDebtsAndBankruptcyAct1993
