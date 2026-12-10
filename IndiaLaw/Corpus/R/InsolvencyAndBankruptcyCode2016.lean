import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.CompetitionAct2002
import IndiaLaw.Corpus.A.ForeignExchangeManagementAct1999
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.IndianPartnershipAct1932
import IndiaLaw.Corpus.A.InsolvencyAndBankruptcyCode2016
import IndiaLaw.Corpus.A.LimitedLiabilityPartnershipAct2008
import IndiaLaw.Corpus.A.MicroSmallAndMediumEnterprisesDevelopmentAct2006
import IndiaLaw.Corpus.A.NationalCapitalRegionPlanningBoardAct1985
import IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002

namespace IndiaLaw.Corpus.R.InsolvencyAndBankruptcyCode2016
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.CompetitionAct2002.index, IndiaLaw.Corpus.A.ForeignExchangeManagementAct1999.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.IndianPartnershipAct1932.index, IndiaLaw.Corpus.A.InsolvencyAndBankruptcyCode2016.index, IndiaLaw.Corpus.A.LimitedLiabilityPartnershipAct2008.index, IndiaLaw.Corpus.A.MicroSmallAndMediumEnterprisesDevelopmentAct2006.index, IndiaLaw.Corpus.A.NationalCapitalRegionPlanningBoardAct1985.index, IndiaLaw.Corpus.A.SecuritisationAndReconstructionOfFinancialAssetsAndEnforcementOfSecurityInterestAct2002.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "1", "(3)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "239", "(2)(ze)"⟩, "clause (ze), (zf), (zg), (zh), (zl), (zm)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "1", "(3)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "239", "(2)(zf)"⟩, "clause (ze), (zf), (zg), (zh), (zl), (zm)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "1", "(3)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "239", "(2)(zg)"⟩, "clause (ze), (zf), (zg), (zh), (zl), (zm)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "1", "(3)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "239", "(2)(zh)"⟩, "clause (ze), (zf), (zg), (zh), (zl), (zm)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "1", "(3)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "239", "(2)(zl)"⟩, "clause (ze), (zf), (zg), (zh), (zl), (zm)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "1", "(3)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "239", "(2)(zm)"⟩, "clause (ze), (zf), (zg), (zh), (zl), (zm)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "7", "(5)(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "21", "(6A)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "52", "(2)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "53", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "52", "(8)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "53", "(1)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "130", "(2)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "122", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "150", "(3)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "150", "(1)(c)"⟩, "clause (c)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(zkb)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "54A", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "255", "(b)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "255", "(1)(e)"⟩, "clause (e)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "255", "(3)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "255", "(1)(e)"⟩, "clause (a) or clause (e) of that sub-section"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "5", "(1)"⟩, ⟨"companies-act-2013", "408", ""⟩, "section 408 of the Companies Act, 2013"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "5", "(23A)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "54G", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 54G"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "7", "(7)(b)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "7", "(5)(b)"⟩, "clause (b) of sub-section (5)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "11", "(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "11", "(b)"⟩, "clauses (a) to (d)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "11", "(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "11", "(c)"⟩, "clauses (a) to (d)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "11", "(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "11", "(d)"⟩, "clauses (a) to (d)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "21", "(2)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "24", "(6A)"⟩, "sub-section (6) or sub-section (6A) or sub-section (5) of section 24"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "22", "(4)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "22", "(3)(b)"⟩, "clause (b) of sub-section (3)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "29A", "(d)(i)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "29A", "(iii)"⟩, "clause (iii)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "29A", "(e)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "29A", "(iii)"⟩, "clause (iii)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "29A", "(i)(i)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "29A", "(ii)"⟩, "clauses (i) and (ii)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "29A", "(i)(i)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "29A", "(iii)"⟩, "clause (iii)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "30", "(2)(ba)(i)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "30", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "31", "(1)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "30", "(4)"⟩, "sub-section (4) of section 30"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(a)(iii)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(c)"⟩, "clauses (a) and (c) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "33", "(1A)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)"⟩, "clause (a) or clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "33", "(1A)(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "33", "(1B)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1A)(b)"⟩, "clause (a) or clause (b) of sub-section (1A)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "33", "(2)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(i)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "33", "(2)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(ii)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "33", "(2)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(iii)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "33", "(2)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(iv)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "33", "(2)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(v)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "33", "(3)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(i)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "33", "(3)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(ii)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "33", "(3)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(iii)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "33", "(3)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(iv)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "33", "(3)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(v)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "33", "(4)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(i)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "33", "(4)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(ii)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "33", "(4)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(iii)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "33", "(4)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(iv)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "33", "(4)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(v)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "35", "(1)(l)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "38", ""⟩, "sections 38 to 42"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "35", "(1)(l)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "39", ""⟩, "sections 38 to 42"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "35", "(1)(l)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "40", ""⟩, "sections 38 to 42"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "35", "(1)(l)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "41", ""⟩, "sections 38 to 42"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "47", "(2)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "47", "(1)(d)"⟩, "clause (a) or (b) or (c) or (d) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "53", "(3)(i)"⟩, ⟨"companies-act-2013", "326", ""⟩, "section 326 of the Companies Act, 2013"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54D", "(2)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "54D", "(4)"⟩, "sub-section (4) or sub-section (12)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54D", "(2)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "54D", "(12)"⟩, "sub-section (4) or sub-section (12)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54J", "(3)(c)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "18", "(f)"⟩, "clauses (e) to (g) of section 18"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54J", "(3)(f)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "25", "(2)(k)"⟩, "clauses (a) to (c) and clause (k) of sub-section (2) of section 25"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54L", "(1)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "54L", "(12)"⟩, "sub-section (4) or sub-section (12)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54L", "(4)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "54L", "(12)"⟩, "sub-section (4) or sub-section (12)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54L", "(4)(b)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(i)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1) of section 33"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54L", "(4)(b)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(ii)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1) of section 33"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54L", "(4)(b)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(iii)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1) of section 33"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54L", "(4)(b)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(iv)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1) of section 33"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54L", "(4)(b)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(v)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1) of section 33"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54N", "(2)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "54N", "(12)"⟩, "sub-section (4) or sub-section (12)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54N", "(4)(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(i)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1) of section 33"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54N", "(4)(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(ii)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1) of section 33"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54N", "(4)(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(iii)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1) of section 33"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54N", "(4)(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(iv)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1) of section 33"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54N", "(4)(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "33", "(1)(b)(v)"⟩, "sub-clauses (i), (ii), (iii), (iv) and (v) of clause (b) of sub-section (1) of section 33"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54N", "(1)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "54N", "(12)"⟩, "sub-section (4) or sub-section (12)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54P", "(1)(f)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "74", "(1)"⟩, "sub-sections (1) and (2) of section 74"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54P", "(1)(f)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "74", "(2)"⟩, "sub-sections (1) and (2) of section 74"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "54P", "(1)(g)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "74", "(3)"⟩, "sub-section (3) of section 74"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "59", "(5B)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "59", "(b)"⟩, "clause (b) thereof"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "59", "(6)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "38", ""⟩, "sections 35 to 53 of Chapter III"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "59", "(6)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "39", ""⟩, "sections 35 to 53 of Chapter III"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "59", "(6)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "40", ""⟩, "sections 35 to 53 of Chapter III"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "59", "(6)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "41", ""⟩, "sections 35 to 53 of Chapter III"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "68", "(i)(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "68", "(c)"⟩, "clauses (c), (d) or clause (e)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "68", "(i)(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "68", "(d)"⟩, "clauses (c), (d) or clause (e)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "68", "(i)(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "68", "(e)"⟩, "clauses (c), (d) or clause (e)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "68", "(i)(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "68", "(i)(b)"⟩, "sub-clause (a) to (f) of clause (i)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "68", "(i)(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "68", "(i)(c)"⟩, "sub-clause (a) to (f) of clause (i)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "68", "(i)(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "68", "(i)(d)"⟩, "sub-clause (a) to (f) of clause (i)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "68", "(i)(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "68", "(i)(e)"⟩, "sub-clause (a) to (f) of clause (i)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "68", "(i)(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "68", "(i)(f)"⟩, "sub-clause (a) to (f) of clause (i)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "77A", "(1)(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "77A", "(b)"⟩, "sub-clauses (a) and (b)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "123", "(3)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "123", "(2)(b)"⟩, "clause (b) of sub-section (2)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "162", "(2)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "162", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "163", "(3)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "163", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "165", "(6)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "165", "(8)(b)"⟩, "clause (b) of sub-section (8)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "168", "(3)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "168", "(2)(b)"⟩, "clause (b) of sub-section (2)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "239", "(2)(ea)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "9", "(3)(e)"⟩, "clause (e) of sub-section (3) of section 9"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "239", "(2)(fc)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "29A", "(j)"⟩, "clause (j) of section 29A"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "239", "(2)(fe)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "54H", "(c)"⟩, "clause (c) of section 54H"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "239", "(2)(g)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "79", "(1)/expl1"⟩, "the Explanation to sub-section (1) of section 79"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "239", "(2)(g)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "239", "(ii)"⟩, "clause (ii)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "239", "(2)(h)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "79", "(13)(e)"⟩, "clause (e) of sub-section (13) of section 79"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "239", "(2)(i)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "79", "(14)(f)"⟩, "clause (f), of sub-section (14) of section 79"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "239", "(2)(k)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "81", "(3)(e)"⟩, "clause (e) of sub-section (3) of section 81"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "239", "(2)(r)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "123", "(1)(d)"⟩, "clause (d) of sub-section (1) of section 123"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "239", "(2)(ze)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "196", "(1)(u)"⟩, "clause (u) of sub-section (1) of section 196"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(b)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "3", "(9)(d)"⟩, "sub-clause (d) of clause (9) of section 3"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(c)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "3", "(13)(f)"⟩, "sub-clause (f) of clause (13) of section 3"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(d)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "5", "(13)(e)"⟩, "clause (e) of sub-section (13) of section 5"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(ea)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "5", "(23C)(e)"⟩, "sub-clause (e) of clause (23C) of section 5"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(f)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "7", "(3)(c)"⟩, "clause (c), of sub-section (3) of section 7"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(fa)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "9", "(3)(e)"⟩, "clause (e) of sub-section (3) of section 9"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(n)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "240", "(a)(iv)"⟩, "sub-clause (iv) of clause (a)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(nb)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "240", "(ii)"⟩, "clause (ii)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(t)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "25", "(2)(k)"⟩, "clause (k) of sub-section (2) of section 25"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(v)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "29", "(2)/expl1"⟩, "the Explanation to sub-section (2) of section 29"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(w)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "240", "(ba)"⟩, "clause (ba)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(wa)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "30", "(4)"⟩, "sub-section (4) of section 30"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(y)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "35", "(1)(o)"⟩, "clause (o), of sub-section (1) of section 35"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(zb)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "36", "(4)(e)"⟩, "clause (e) of sub-section (4) of section 36"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(zc)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "37", "(1)(g)"⟩, "clause (g) of sub-section (1) of section 37"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(zh)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "52", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 52"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(zi)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "52", "(3)(b)"⟩, "clause (b) of sub-section (3) of section 52"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(zjb)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "53", "(1)(b)(ii)"⟩, "sub-clause (ii) of clause (b) of sub-section (1) of section 53"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(zkc)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "54A", "(4)(d)"⟩, "clause (d) of sub-section (4) of section 54A"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(zkd)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "240", "(1)(c)"⟩, "clause (c) of sub-section (1)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(zkh)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "240", "(g)"⟩, "clause (g)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(zkh)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "54F", "(2)(i)"⟩, "clause (i) of sub-section (2) of section 54F"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(zki)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "240", "(f)(iv)"⟩, "sub-clause (iv) of clause (f)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(zkw)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "54", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 54"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(zma)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "59", "(5A)(c)"⟩, "clause (c) of sub-section (5A) of section 59"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(zzd)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "204", "(g)"⟩, "clause (g) of section 204"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(zzf)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "196", "/expl1"⟩, "Explanation to section 196"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(zzg)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "196", "(m)"⟩, "clause (m), of section 196"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(zzj)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "208", "(2)(f)"⟩, "clause (f) of sub-section (2) of section 208"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "240", "(2)(zzzb)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "240", "(6)"⟩, "sub-section (6)"⟩,
  ⟨⟨"insolvency-and-bankruptcy-code-2016", "255", "(1)(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "255", "(b)(ii)"⟩, "sub-clauses (i) and (ii) of clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 10 := by decide +kernel

end IndiaLaw.Corpus.R.InsolvencyAndBankruptcyCode2016
