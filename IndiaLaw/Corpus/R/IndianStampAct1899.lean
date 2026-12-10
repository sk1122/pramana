import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.DepositoriesAct1996
import IndiaLaw.Corpus.A.FactoringRegulationAct2011
import IndiaLaw.Corpus.A.IndianStampAct1899
import IndiaLaw.Corpus.A.IndianSuccessionAct1925
import IndiaLaw.Corpus.A.InformationTechnologyAct2000
import IndiaLaw.Corpus.A.LegalPractitionersAct1879
import IndiaLaw.Corpus.A.RegionalRuralBanksAct1976
import IndiaLaw.Corpus.A.RegistrationAct1908
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992
import IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002
import IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005
import IndiaLaw.Corpus.A.StateBankOfIndiaAct1955
import IndiaLaw.Corpus.A.TransferOfPropertyAct1882

namespace IndiaLaw.Corpus.R.IndianStampAct1899
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.DepositoriesAct1996.index, IndiaLaw.Corpus.A.FactoringRegulationAct2011.index, IndiaLaw.Corpus.A.IndianStampAct1899.index, IndiaLaw.Corpus.A.IndianSuccessionAct1925.index, IndiaLaw.Corpus.A.InformationTechnologyAct2000.index, IndiaLaw.Corpus.A.LegalPractitionersAct1879.index, IndiaLaw.Corpus.A.RegionalRuralBanksAct1976.index, IndiaLaw.Corpus.A.RegistrationAct1908.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992.index, IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002.index, IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005.index, IndiaLaw.Corpus.A.StateBankOfIndiaAct1955.index, IndiaLaw.Corpus.A.TransferOfPropertyAct1882.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"indian-stamp-act-1899", "33", "(3)"⟩, ⟨"indian-stamp-act-1899", "33", "(2)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"indian-stamp-act-1899", "40", "(3)(a)"⟩, ⟨"indian-stamp-act-1899", "40", "(1)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"indian-stamp-act-1899", "50", ""⟩, ⟨"indian-stamp-act-1899", "49", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"indian-stamp-act-1899", "60", "(1)"⟩, ⟨"indian-stamp-act-1899", "57", "(1)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"indian-stamp-act-1899", "60", "(1)"⟩, ⟨"indian-stamp-act-1899", "57", "(1)(c)"⟩, "clause (c)"⟩,
  ⟨⟨"indian-stamp-act-1899", "99", "(a)"⟩, ⟨"indian-stamp-act-1899", "99", "(2)(f)"⟩, "clause (f)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"indian-stamp-act-1899", "2", "(23A)(ii)"⟩, ⟨"reserve-bank-of-india-act-1934", "45U", ""⟩, "clause (a) of section 45U of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"indian-stamp-act-1899", "3", "(4)"⟩, ⟨"indian-stamp-act-1899", "3B", ""⟩, "Section 3B of the Indian Stamp Act, 1899"⟩,
  ⟨⟨"indian-stamp-act-1899", "8E", "(f)"⟩, ⟨"banking-regulation-act-1949", "5", "(cci)"⟩, "clause (cci) of section 5 of the Banking Regulation Act, 1949"⟩,
  ⟨⟨"indian-stamp-act-1899", "9", "(2)(a)"⟩, ⟨"indian-stamp-act-1899", "9", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"indian-stamp-act-1899", "42", "(2)(b)"⟩, ⟨"indian-stamp-act-1899", "42", "(3)"⟩, "clause 3"⟩,
  ⟨⟨"indian-stamp-act-1899", "56", "(1)"⟩, ⟨"indian-stamp-act-1899", "56", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"indian-stamp-act-1899", "85", "(a)"⟩, ⟨"indian-stamp-act-1899", "6A", ""⟩, "Section 6A"⟩,
  ⟨⟨"indian-stamp-act-1899", "99", "(a)(i)"⟩, ⟨"legal-practitioners-act-1879", "42", ""⟩, "sub-section (1) of section 42 of the Legal Practitioners Act, 1879"⟩,
  ⟨⟨"indian-stamp-act-1899", "99", "(2)(b)"⟩, ⟨"indian-stamp-act-1899", "6A", ""⟩, "Section 6A"⟩,
  ⟨⟨"indian-stamp-act-1899", "99", "(2)(b)(i)"⟩, ⟨"indian-stamp-act-1899", "6A", ""⟩, "section 6A"⟩,
  ⟨⟨"indian-stamp-act-1899", "99", "(2)(a)"⟩, ⟨"indian-stamp-act-1899", "6A", ""⟩, "section 6A"⟩,
  ⟨⟨"indian-stamp-act-1899", "99", "(2)(c)(ii)"⟩, ⟨"indian-stamp-act-1899", "6A", ""⟩, "section 6A"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 8 := by decide +kernel

end IndiaLaw.Corpus.R.IndianStampAct1899
