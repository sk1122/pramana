import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.ChitFundsAct1982
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.InsuranceRegulatoryAndDevelopmentAuthorityAct1999
import IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019
import IndiaLaw.Corpus.A.NationalBankForAgricultureAndRuralDevelopmentAct1981
import IndiaLaw.Corpus.A.NationalBankForFinancingInfrastructureAndDevelopmentAct2021
import IndiaLaw.Corpus.A.NationalHousingBankAct1987
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992
import IndiaLaw.Corpus.A.SmallIndustriesDevelopmentBankOfIndiaAct1989
import IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005

namespace IndiaLaw.Corpus.R.ReserveBankOfIndiaAct1934
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.ChitFundsAct1982.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.InsuranceRegulatoryAndDevelopmentAuthorityAct1999.index, IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019.index, IndiaLaw.Corpus.A.NationalBankForAgricultureAndRuralDevelopmentAct1981.index, IndiaLaw.Corpus.A.NationalBankForFinancingInfrastructureAndDevelopmentAct2021.index, IndiaLaw.Corpus.A.NationalHousingBankAct1987.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992.index, IndiaLaw.Corpus.A.SmallIndustriesDevelopmentBankOfIndiaAct1989.index, IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"reserve-bank-of-india-act-1934", "10", "(3)"⟩, ⟨"banking-regulation-act-1949", "10", "(1)(a)"⟩, "clause (a), clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "45H", "(a)"⟩, ⟨"reserve-bank-of-india-act-1934", "45H", "(4)(c)"⟩, "clause (c)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "45H", "(bb)(iii)"⟩, ⟨"banking-regulation-act-1949", "5", "(c)"⟩, "clause (c) of section 5"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "45L", "(3)"⟩, ⟨"reserve-bank-of-india-act-1934", "45L", "(1)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "45NAA", "(2)(b)"⟩, ⟨"companies-act-2013", "133", ""⟩, "section 133"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "46", "(3)"⟩, ⟨"reserve-bank-of-india-act-1934", "46", "(1)(i)(b)"⟩, "clauses (b), (e), (f) or (g) of that sub-section"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "46", "(3)"⟩, ⟨"reserve-bank-of-india-act-1934", "46", "(1)(i)(e)"⟩, "clauses (b), (e), (f) or (g) of that sub-section"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "46", "(3)"⟩, ⟨"reserve-bank-of-india-act-1934", "46", "(1)(i)(f)"⟩, "clauses (b), (e), (f) or (g) of that sub-section"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "46", "(3)"⟩, ⟨"reserve-bank-of-india-act-1934", "46", "(1)(i)(g)"⟩, "clauses (b), (e), (f) or (g) of that sub-section"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "46", "(1)"⟩, ⟨"reserve-bank-of-india-act-1934", "46", "(2)(d)"⟩, "clause (d)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "46", "(2)"⟩, ⟨"reserve-bank-of-india-act-1934", "46", "(1)(i)(d)"⟩, "clause (d) or clause (e) or clause (f) or clause (g) or clause (h) of sub-section (1)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "46", "(2)"⟩, ⟨"reserve-bank-of-india-act-1934", "46", "(1)(i)(e)"⟩, "clause (d) or clause (e) or clause (f) or clause (g) or clause (h) of sub-section (1)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "46", "(2)"⟩, ⟨"reserve-bank-of-india-act-1934", "46", "(1)(i)(f)"⟩, "clause (d) or clause (e) or clause (f) or clause (g) or clause (h) of sub-section (1)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "46", "(2)"⟩, ⟨"reserve-bank-of-india-act-1934", "46", "(1)(i)(g)"⟩, "clause (d) or clause (e) or clause (f) or clause (g) or clause (h) of sub-section (1)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "58G", "(1)(a)"⟩, ⟨"reserve-bank-of-india-act-1934", "58B", "(4A)"⟩, "sub-section (4A)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"reserve-bank-of-india-act-1934", "2", "(cii)"⟩, ⟨"reserve-bank-of-india-act-1934", "45ZA", ""⟩, "sub-section (1) of section 45ZA"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "2", "(cci)"⟩, ⟨"reserve-bank-of-india-act-1934", "45ZB", ""⟩, "sub-section (1) of section 45ZB"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "2", "(cccc)"⟩, ⟨"reserve-bank-of-india-act-1934", "17", "(12AB)"⟩, "sub-section (12AB) of section 17"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "8", "(3)"⟩, ⟨"reserve-bank-of-india-act-1934", "8", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "8", "(4)"⟩, ⟨"reserve-bank-of-india-act-1934", "8", "(1)(d)"⟩, "clause (d) of sub-section (1)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "10", "(3)"⟩, ⟨"reserve-bank-of-india-act-1934", "10", "(1)(d)"⟩, "clause (a), clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "10", "(3)"⟩, ⟨"reserve-bank-of-india-act-1934", "10", "(1)(e)"⟩, "clause (a), clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "10", "(3)"⟩, ⟨"reserve-bank-of-india-act-1934", "8", "(1)(d)"⟩, "clause (d) of sub-section (1) of section 8"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "12", "(1)"⟩, ⟨"reserve-bank-of-india-act-1934", "12", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "17", "(1A)(a)(i)"⟩, ⟨"reserve-bank-of-india-act-1934", "46C", ""⟩, "section 46C"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "17", "(1A)(a)(i)"⟩, ⟨"reserve-bank-of-india-act-1934", "46D", ""⟩, "section 46D"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "18A", "(b)"⟩, ⟨"reserve-bank-of-india-act-1934", "18A", "(3A)"⟩, "clause (3A)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "18A", "(b)"⟩, ⟨"reserve-bank-of-india-act-1934", "18A", "(3B)"⟩, "clause (3B)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "18A", "(b)"⟩, ⟨"reserve-bank-of-india-act-1934", "18", "(3)"⟩, "clause (3) of section 18"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "18A", "(b)(i)"⟩, ⟨"reserve-bank-of-india-act-1934", "17", "(3A)"⟩, "clause (3A) of section 17"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "18A", "(b)(i)"⟩, ⟨"reserve-bank-of-india-act-1934", "18A", "(ii)"⟩, "clause (ii)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "18A", "(b)(i)"⟩, ⟨"reserve-bank-of-india-act-1934", "18A", "(3B)"⟩, "clause (3B) of the said section"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "33", "(3)"⟩, ⟨"reserve-bank-of-india-act-1934", "17", "(4E)"⟩, "clause (4E) of section 17"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "33", "(3)"⟩, ⟨"reserve-bank-of-india-act-1934", "17", "(2)(a)"⟩, "sub-clause (a) or sub-clause (b) or sub-clause (bb) of clause (2) of section 17"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "33", "(3)"⟩, ⟨"reserve-bank-of-india-act-1934", "17", "(2)(b)"⟩, "sub-clause (a) or sub-clause (b) or sub-clause (bb) of clause (2) of section 17"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "33", "(3)"⟩, ⟨"reserve-bank-of-india-act-1934", "17", "(2)(bb)"⟩, "sub-clause (a) or sub-clause (b) or sub-clause (bb) of clause (2) of section 17"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "33", "(3)"⟩, ⟨"reserve-bank-of-india-act-1934", "18", "(1)"⟩, "clause (1) of section 18"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "42", "(1)(iiia)(iv)"⟩, ⟨"banking-regulation-act-1949", "42", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "42", "(3)"⟩, ⟨"reserve-bank-of-india-act-1934", "2A", ""⟩, "section (2A)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "42", "(3A)(a)"⟩, ⟨"reserve-bank-of-india-act-1934", "42", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "42", "(4)(b)"⟩, ⟨"reserve-bank-of-india-act-1934", "42", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "42", "(6)(b)(i)"⟩, ⟨"reserve-bank-of-india-act-1934", "42", "(b)(ii)"⟩, "sub-clause (i) or sub-clause (ii) of clause (b)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "45H", "(6)(i)"⟩, ⟨"reserve-bank-of-india-act-1934", "45H", "(4)(g)"⟩, "clauses (a) to (g) of sub-section (4)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "45H", "(6)(i)(a)"⟩, ⟨"reserve-bank-of-india-act-1934", "45H", "(ii)"⟩, "clause (ii)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "45H", "(6)(i)(a)"⟩, ⟨"reserve-bank-of-india-act-1934", "45H", "(iii)"⟩, "clause (iii)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "45NAA", "(2)(b)"⟩, ⟨"companies-act-2013", "469", ""⟩, "section 469 of the Companies Act, 2013"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "45S", "(1)(i)"⟩, ⟨"reserve-bank-of-india-act-1934", "45", "(c)"⟩, "clause (c) of section 45"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "46", "(2)"⟩, ⟨"reserve-bank-of-india-act-1934", "45W", ""⟩, "section 45W"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "46", "(1)(i)"⟩, ⟨"reserve-bank-of-india-act-1934", "45U", ""⟩, "clause (e) of section 45U"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "46", "(1)"⟩, ⟨"reserve-bank-of-india-act-1934", "45ZB", ""⟩, "clause (d) of sub-section (2) of section 45ZB"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "46", "(2)"⟩, ⟨"reserve-bank-of-india-act-1934", "45ZB", ""⟩, "clause (d) of sub-section (2) of section 45ZB"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "46", "(2)"⟩, ⟨"reserve-bank-of-india-act-1934", "46", "(1)(h)"⟩, "clause (d) or clause (e) or clause (f) or clause (g) or clause (h) of sub-section (1)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "46", "(2)(b)"⟩, ⟨"reserve-bank-of-india-act-1934", "45ZL", ""⟩, "sub-section (11) of section 45ZL"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "46", "(2)(a)"⟩, ⟨"reserve-bank-of-india-act-1934", "45ZC", ""⟩, "sub-section (3) of section 45ZC"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "46", "(2)(b)"⟩, ⟨"reserve-bank-of-india-act-1934", "45ZD", ""⟩, "sub-section (2) of section 45ZD"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "58", "(2)(pp)"⟩, ⟨"reserve-bank-of-india-act-1934", "45", "(c)"⟩, "clause (c) of section 45"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "58", "(2)(qa)"⟩, ⟨"reserve-bank-of-india-act-1934", "45ZD", ""⟩, "sub-section (2) of section 45ZD"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "58", "(2)(qb)"⟩, ⟨"reserve-bank-of-india-act-1934", "45ZG", ""⟩, "sub-section (2) of section 45ZG"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "58", "(2)(qc)"⟩, ⟨"reserve-bank-of-india-act-1934", "45ZI", ""⟩, "sub-section (12) of section 45ZI"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "58", "(2)(qd)"⟩, ⟨"reserve-bank-of-india-act-1934", "45ZJ", ""⟩, "sub-section (2) of section 45ZJ"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "58", "(2)(qe)"⟩, ⟨"reserve-bank-of-india-act-1934", "45ZM", ""⟩, "sub-section (2) of section 45ZM"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "58B", "(5)(a)(i)"⟩, ⟨"reserve-bank-of-india-act-1934", "58B", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"reserve-bank-of-india-act-1934", "58G", "(1)(a)"⟩, ⟨"reserve-bank-of-india-act-1934", "58B", "(5)(aa)"⟩, "clause (a) or clause (aa) of sub-section (5) of section 58B"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 18 := by decide +kernel

end IndiaLaw.Corpus.R.ReserveBankOfIndiaAct1934
