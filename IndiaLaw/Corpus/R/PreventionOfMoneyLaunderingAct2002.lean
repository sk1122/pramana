import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ArmsAct1959
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.CentralSalesTaxAct1956
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.ChitFundsAct1982
import IndiaLaw.Corpus.A.CompanySecretariesAct1980
import IndiaLaw.Corpus.A.DepositInsuranceAndCreditGuaranteeCorporationAct1961
import IndiaLaw.Corpus.A.ForeignExchangeManagementAct1999
import IndiaLaw.Corpus.A.InsuranceRegulatoryAndDevelopmentAuthorityAct1999
import IndiaLaw.Corpus.A.NarcoticDrugsAndPsychotropicSubstancesAct1985
import IndiaLaw.Corpus.A.NationalHousingBankAct1987
import IndiaLaw.Corpus.A.PassportsAct1967
import IndiaLaw.Corpus.A.PreventionOfMoneyLaunderingAct2002
import IndiaLaw.Corpus.A.RegistrationAct1908
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992

namespace IndiaLaw.Corpus.R.PreventionOfMoneyLaunderingAct2002
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ArmsAct1959.index, IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.CentralSalesTaxAct1956.index, IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.ChitFundsAct1982.index, IndiaLaw.Corpus.A.CompanySecretariesAct1980.index, IndiaLaw.Corpus.A.DepositInsuranceAndCreditGuaranteeCorporationAct1961.index, IndiaLaw.Corpus.A.ForeignExchangeManagementAct1999.index, IndiaLaw.Corpus.A.InsuranceRegulatoryAndDevelopmentAuthorityAct1999.index, IndiaLaw.Corpus.A.NarcoticDrugsAndPsychotropicSubstancesAct1985.index, IndiaLaw.Corpus.A.NationalHousingBankAct1987.index, IndiaLaw.Corpus.A.PassportsAct1967.index, IndiaLaw.Corpus.A.PreventionOfMoneyLaunderingAct2002.index, IndiaLaw.Corpus.A.RegistrationAct1908.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"prevention-of-money-laundering-act-2002", "8", "(3)"⟩, ⟨"prevention-of-money-laundering-act-2002", "8", "(2)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "11A", "(2)"⟩, ⟨"passports-act-1967", "4", "(1)(b)"⟩, "clauses (b), (c) and (d) of sub-section (1)"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "11A", "(2)"⟩, ⟨"passports-act-1967", "4", "(1)(c)"⟩, "clauses (b), (c) and (d) of sub-section (1)"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "11A", "(4)"⟩, ⟨"passports-act-1967", "4", "(1)(b)"⟩, "clause (a) or clause (b) of sub-section (1)"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "72", "(1)(a)(i)"⟩, ⟨"prevention-of-money-laundering-act-2002", "8", "(2)(b)"⟩, "clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"prevention-of-money-laundering-act-2002", "2", "(1)(l)"⟩, ⟨"reserve-bank-of-india-act-1934", "45", "(c)"⟩, "clause (c) of section 45"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "2", "(1)(q)"⟩, ⟨"reserve-bank-of-india-act-1934", "45", "(f)"⟩, "clause (f) of section 45"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "11A", "(2)"⟩, ⟨"prevention-of-money-laundering-act-2002", "11A", "(1)(d)"⟩, "clauses (b), (c) and (d) of sub-section (1)"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "66", "(1)(i)"⟩, ⟨"prevention-of-money-laundering-act-2002", "66", "(ii)"⟩, "clause (i) or clause (ii)"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "72", "(2)(a)(i)"⟩, ⟨"prevention-of-money-laundering-act-2002", "72", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "73", "(2)(g)"⟩, ⟨"prevention-of-money-laundering-act-2002", "11", "(1)(f)"⟩, "clause (f) of sub-section (1) of section 11"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "73", "(2)(jjd)"⟩, ⟨"prevention-of-money-laundering-act-2002", "13", "(2)(c)"⟩, "clause (c) of sub-section (2) of section 13"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "73", "(2)(u)"⟩, ⟨"prevention-of-money-laundering-act-2002", "35", "(2)(i)"⟩, "clause (i) of sub-section (2) of section 35"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "73", "(2)(ua)(v)"⟩, ⟨"prevention-of-money-laundering-act-2002", "50", "(1)(f)"⟩, "clause (f) of sub-section (1) of section 50"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "75", "(2)"⟩, ⟨"arms-act-1959", "7", ""⟩, "section 7 of the Arms Act, 1959"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "75", "(2)"⟩, ⟨"arms-act-1959", "24A", ""⟩, "section 24A of the Arms Act, 1959"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "75", "(2)"⟩, ⟨"arms-act-1959", "24B", ""⟩, "section 24B of the Arms Act, 1959"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "75", "(2)"⟩, ⟨"arms-act-1959", "3", ""⟩, "section 3, 4, 10 or section 12 of the Arms Act, 1959"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "75", "(2)"⟩, ⟨"arms-act-1959", "4", ""⟩, "section 3, 4, 10 or section 12 of the Arms Act, 1959"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "75", "(2)"⟩, ⟨"arms-act-1959", "12", ""⟩, "section 3, 4, 10 or section 12 of the Arms Act, 1959"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "75", "(2)"⟩, ⟨"arms-act-1959", "26", ""⟩, "sub-section (1) of section 26 of the said Act"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "75", "(2)"⟩, ⟨"arms-act-1959", "6", ""⟩, "section 5, 6, 7 or section 11 of the Arms Act, 1959"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "75", "(2)"⟩, ⟨"arms-act-1959", "11", ""⟩, "section 5, 6, 7 or section 11 of the Arms Act, 1959"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "75", "(2)"⟩, ⟨"prevention-of-money-laundering-act-2002", "17A", ""⟩, "section 17A"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "75", "(2)"⟩, ⟨"prevention-of-money-laundering-act-2002", "49B", ""⟩, "section 49B"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "75", "(2)"⟩, ⟨"prevention-of-money-laundering-act-2002", "28", ""⟩, "section 3 28"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "75", "(2)"⟩, ⟨"prevention-of-money-laundering-act-2002", "52A", ""⟩, "section 52A"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "75", "(4)(c)"⟩, ⟨"prevention-of-money-laundering-act-2002", "75", "(3)"⟩, "clause 3"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "75", "(4)(e)"⟩, ⟨"prevention-of-money-laundering-act-2002", "75", "(II)"⟩, "clause II"⟩,
  ⟨⟨"prevention-of-money-laundering-act-2002", "75", "(4)(g)"⟩, ⟨"prevention-of-money-laundering-act-2002", "75", "(22)"⟩, "clause 22"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 13 := by decide +kernel

end IndiaLaw.Corpus.R.PreventionOfMoneyLaunderingAct2002
