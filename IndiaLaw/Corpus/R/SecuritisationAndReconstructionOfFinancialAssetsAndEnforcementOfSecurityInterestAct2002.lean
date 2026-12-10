import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.IndianStampAct1899
import IndiaLaw.Corpus.A.InformationTechnologyAct2000
import IndiaLaw.Corpus.A.RegistrationAct1908
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.SaleOfGoodsAct1930
import IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992
import IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002
import IndiaLaw.Corpus.A.StateBankOfIndiaAct1955
import IndiaLaw.Corpus.A.TransferOfPropertyAct1882

namespace IndiaLaw.Corpus.R.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.IndianStampAct1899.index, IndiaLaw.Corpus.A.InformationTechnologyAct2000.index, IndiaLaw.Corpus.A.RegistrationAct1908.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.SaleOfGoodsAct1930.index, IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992.index, IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002.index, IndiaLaw.Corpus.A.StateBankOfIndiaAct1955.index, IndiaLaw.Corpus.A.TransferOfPropertyAct1882.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "7", "(1)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "5", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "7", "(3)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "5", "(2)"⟩, "sub-section (2)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "2", "(1)(iiib)(iv)"⟩, ⟨"reserve-bank-of-india-act-1934", "45", "(f)"⟩, "clause (f) of section 45"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "4", "(1)(a)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "3", "(3)(d)"⟩, "clauses (a) to (g) of sub-section (3) of section 3"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "4", "(1)(a)(i)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "4", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "4", "(1)(a)(i)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "4", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "4", "(1)(a)(i)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "4", "(e)(iv)"⟩, "sub-clause (iv) of clause (e)"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "7", "(1)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "7", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "13", "(3A)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "17A", ""⟩, "section 17A"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "13", "(13)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "17A", ""⟩, "section 17A"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "17", "(4A)(i)(a)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "17", "(i)(b)"⟩, "sub-clause (a) or sub-clause (b) or sub-clause (c) or sub-clause (d) of clause (i)"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "17", "(4A)(i)(a)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "17", "(i)(c)"⟩, "sub-clause (a) or sub-clause (b) or sub-clause (c) or sub-clause (d) of clause (i)"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "17", "(4A)(i)(a)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "17", "(i)(d)"⟩, "sub-clause (a) or sub-clause (b) or sub-clause (c) or sub-clause (d) of clause (i)"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "18C", "(1)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "17A", ""⟩, "section 17A"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "18C", "(1)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "18B", ""⟩, "section 18B"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "18C", "(5)(i)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "17A", ""⟩, "section 17A"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "18C", "(5)(i)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "18B", ""⟩, "section 18B"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "19", ""⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "17A", ""⟩, "section 17 or section 17A"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "19", ""⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "18B", ""⟩, "section 18B"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "19", "(ii)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "17A", ""⟩, "section 17A"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "19", "(iv)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "18B", ""⟩, "section 18B"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "19A", ""⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "17A", ""⟩, "sections 17A and 18B"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "19A", ""⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "18B", ""⟩, "sections 17A and 18B"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "19A", "(i)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "18B", ""⟩, "section 18B"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "19A", "(ii)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "17A", ""⟩, "section 17A"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "23", "(1)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "20", "(7)"⟩, "sub-section (7) of section 20"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "38", "(2)(bca)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "20A", ""⟩, "sub-section (1) of section 20A"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "42", "(2)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "4A", ""⟩, "section 4A"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "42", "(2)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "42", "(vi)"⟩, "clause (vi)"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "42", "(2)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "42", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "42", "(2)"⟩, ⟨"securitisation-and-reconstruction-of-financial-assets-and-enforcement-of-security-interest-act-2002", "42", "(ib)"⟩, "sub-clause (ib)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 16 := by decide +kernel

end IndiaLaw.Corpus.R.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002
