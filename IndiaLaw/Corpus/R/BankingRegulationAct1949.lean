import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.DepositInsuranceAndCreditGuaranteeCorporationAct1961
import IndiaLaw.Corpus.A.InsolvencyAndBankruptcyCode2016
import IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019
import IndiaLaw.Corpus.A.NationalBankForAgricultureAndRuralDevelopmentAct1981
import IndiaLaw.Corpus.A.NationalBankForFinancingInfrastructureAndDevelopmentAct2021
import IndiaLaw.Corpus.A.NationalHousingBankAct1987
import IndiaLaw.Corpus.A.RegionalRuralBanksAct1976
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.SmallIndustriesDevelopmentBankOfIndiaAct1989
import IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005
import IndiaLaw.Corpus.A.StateBankOfIndiaAct1955

namespace IndiaLaw.Corpus.R.BankingRegulationAct1949
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.DepositInsuranceAndCreditGuaranteeCorporationAct1961.index, IndiaLaw.Corpus.A.InsolvencyAndBankruptcyCode2016.index, IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019.index, IndiaLaw.Corpus.A.NationalBankForAgricultureAndRuralDevelopmentAct1981.index, IndiaLaw.Corpus.A.NationalBankForFinancingInfrastructureAndDevelopmentAct2021.index, IndiaLaw.Corpus.A.NationalHousingBankAct1987.index, IndiaLaw.Corpus.A.RegionalRuralBanksAct1976.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.SmallIndustriesDevelopmentBankOfIndiaAct1989.index, IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005.index, IndiaLaw.Corpus.A.StateBankOfIndiaAct1955.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"banking-regulation-act-1949", "24", "(3)"⟩, ⟨"banking-regulation-act-1949", "18", "(1)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"banking-regulation-act-1949", "43A", "(2)(a)"⟩, ⟨"banking-regulation-act-1949", "43A", "(7)(b)"⟩, "clause (a) and clause (b)"⟩,
  ⟨⟨"banking-regulation-act-1949", "43A", "(3)"⟩, ⟨"banking-regulation-act-1949", "41A", "(1)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"banking-regulation-act-1949", "43A", "(3)"⟩, ⟨"banking-regulation-act-1949", "43A", "(7)(b)"⟩, "clause (b) of that sub-section"⟩,
  ⟨⟨"banking-regulation-act-1949", "47A", "(7)"⟩, ⟨"banking-regulation-act-1949", "46", "(3)"⟩, "sub-section (3)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"banking-regulation-act-1949", "10", "(1)(a)"⟩, ⟨"banking-regulation-act-1949", "10", "(b)(iii)"⟩, "sub-clause (iii) of clause (b)"⟩,
  ⟨⟨"banking-regulation-act-1949", "10", "(2)"⟩, ⟨"banking-regulation-act-1949", "10", "(1)(b)(iii)"⟩, "sub-clause (iii) of clause (b) of sub-section (1)"⟩,
  ⟨⟨"banking-regulation-act-1949", "11", "(2A)"⟩, ⟨"banking-regulation-act-1949", "11", "(2)(b)(ii)"⟩, "sub-clause (ii) of clause (b) of sub-section (2)"⟩,
  ⟨⟨"banking-regulation-act-1949", "19", "(4)"⟩, ⟨"banking-regulation-act-1949", "19", "(1)(c)"⟩, "clause (c) of sub-section (1)"⟩,
  ⟨⟨"banking-regulation-act-1949", "21", "(2)(a)"⟩, ⟨"banking-regulation-act-1949", "21", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"banking-regulation-act-1949", "22", "(4)(i)"⟩, ⟨"banking-regulation-act-1949", "22", "(ii)"⟩, "clause (ii) or clause (iii)"⟩,
  ⟨⟨"banking-regulation-act-1949", "22", "(4)(i)"⟩, ⟨"banking-regulation-act-1949", "22", "(iii)"⟩, "clause (ii) or clause (iii)"⟩,
  ⟨⟨"banking-regulation-act-1949", "24", "(3)"⟩, ⟨"banking-regulation-act-1949", "24", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"banking-regulation-act-1949", "24", "(3)"⟩, ⟨"banking-regulation-act-1949", "24", "(4)(a)"⟩, "clause (a) of sub-section (4)"⟩,
  ⟨⟨"banking-regulation-act-1949", "24", "(3)"⟩, ⟨"banking-regulation-act-1949", "24", "(4)(b)"⟩, "clause (b) of sub-section (4)"⟩,
  ⟨⟨"banking-regulation-act-1949", "24", "(3)"⟩, ⟨"banking-regulation-act-1949", "24", "(5)"⟩, "sub-section (4) and sub-section (5)"⟩,
  ⟨⟨"banking-regulation-act-1949", "24", "(7)"⟩, ⟨"banking-regulation-act-1949", "24", "(4)(b)"⟩, "clause (b) of sub-section (4)"⟩,
  ⟨⟨"banking-regulation-act-1949", "35", "(2)"⟩, ⟨"banking-regulation-act-1949", "35", "(1A)"⟩, "sub-section (1A)"⟩,
  ⟨⟨"banking-regulation-act-1949", "35", "(3)"⟩, ⟨"banking-regulation-act-1949", "35", "(1A)"⟩, "sub-section (1A)"⟩,
  ⟨⟨"banking-regulation-act-1949", "36", "(1)(c)"⟩, ⟨"reserve-bank-of-india-act-1934", "18", "(1)(3)"⟩, "clause (3) of sub-section (1) of section 18 of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"banking-regulation-act-1949", "36", "(2)"⟩, ⟨"reserve-bank-of-india-act-1934", "17", "(2)"⟩, "clause (2) of section 17 of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"banking-regulation-act-1949", "38", "(3)(a)(i)"⟩, ⟨"reserve-bank-of-india-act-1934", "35", "(4)(a)"⟩, "clause (a) of sub-section (4) of section 35"⟩,
  ⟨⟨"banking-regulation-act-1949", "38", "(3)(a)(i)"⟩, ⟨"reserve-bank-of-india-act-1934", "42", "(3A)(b)"⟩, "clause (b) of sub-section (3A) of section 42 of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"banking-regulation-act-1949", "43A", "(3)"⟩, ⟨"banking-regulation-act-1949", "43A", "(2)(b)"⟩, "clause (a) or clause (b) of sub-section (2)"⟩,
  ⟨⟨"banking-regulation-act-1949", "43A", "(4)"⟩, ⟨"banking-regulation-act-1949", "43A", "(2)(b)"⟩, "clause (a) and clause (b) of sub-section (2)"⟩,
  ⟨⟨"banking-regulation-act-1949", "43A", "(7)(c)"⟩, ⟨"banking-regulation-act-1949", "43A", "(2)(b)"⟩, "clause (b) of sub-section (2)"⟩,
  ⟨⟨"banking-regulation-act-1949", "43A", "(7)(d)"⟩, ⟨"banking-regulation-act-1949", "43A", "(2)(b)"⟩, "clause (a) and clause (b) of sub-section (2)"⟩,
  ⟨⟨"banking-regulation-act-1949", "51", "(1)"⟩, ⟨"banking-regulation-act-1949", "30", "(29A)"⟩, "sub-section (3), 29A sub-sections (1B), (1C) and (2) of section 30, 31, 34, 35"⟩,
  ⟨⟨"banking-regulation-act-1949", "51", "(1)"⟩, ⟨"banking-regulation-act-1949", "51", "(1)(d)"⟩, "clause (d) of sub-section (1)"⟩,
  ⟨⟨"banking-regulation-act-1949", "51", "(1)(a)"⟩, ⟨"banking-regulation-act-1949", "10", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 10"⟩,
  ⟨⟨"banking-regulation-act-1949", "51", "(1)(b)"⟩, ⟨"banking-regulation-act-1949", "20", "(1)(b)(iii)"⟩, "sub-clause (iii) of clause (b) of sub-section (1) of section 20"⟩,
  ⟨⟨"banking-regulation-act-1949", "51", "(1)(b)"⟩, ⟨"banking-regulation-act-1949", "51", "(b)(iii)"⟩, "sub-clause (iii) of clause (b)"⟩,
  ⟨⟨"banking-regulation-act-1949", "56", "(1A)"⟩, ⟨"banking-regulation-act-1949", "56", "(c)(cci)"⟩, "sub-clause (cci) of clause (c) of section 56 of the Banking Regulation Act, 1949"⟩,
  ⟨⟨"banking-regulation-act-1949", "56", "(2)(c)"⟩, ⟨"banking-regulation-act-1949", "56", "(b)(i)"⟩, "sub-clause (i) or sub-clauses (ii) of clause (b)"⟩,
  ⟨⟨"banking-regulation-act-1949", "56", "(2)(c)"⟩, ⟨"banking-regulation-act-1949", "56", "(b)(ii)"⟩, "sub-clause (i) or sub-clauses (ii) of clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.BankingRegulationAct1949
