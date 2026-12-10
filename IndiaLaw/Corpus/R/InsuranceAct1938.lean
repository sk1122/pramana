import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.InsuranceAct1938
import IndiaLaw.Corpus.A.InsuranceRegulatoryAndDevelopmentAuthorityAct1999
import IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019
import IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992
import IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005

namespace IndiaLaw.Corpus.R.InsuranceAct1938
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.InsuranceAct1938.index, IndiaLaw.Corpus.A.InsuranceRegulatoryAndDevelopmentAuthorityAct1999.index, IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019.index, IndiaLaw.Corpus.A.SecuritiesAndExchangeBoardOfIndiaAct1992.index, IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"insurance-act-1938", "33", "(6)(a)"⟩, ⟨"companies-act-2013", "210", "(1)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"insurance-act-1938", "64VC", "(2)(db)"⟩, ⟨"insurance-act-1938", "6A", "(1)"⟩, "sub-section (I) of section 6A"⟩,
  ⟨⟨"insurance-act-1938", "64VC", "(2)(h)"⟩, ⟨"insurance-act-1938", "20", "(1)"⟩, "sub-section (I) of section 20"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"insurance-act-1938", "2", "(3)(ii)"⟩, ⟨"insurance-act-1938", "2", "(iii)"⟩, "sub-clauses (i) and (iii)"⟩,
  ⟨⟨"insurance-act-1938", "2", "(13BA)"⟩, ⟨"companies-act-2013", "408", ""⟩, "section 408 of the Companies Act, 2013"⟩,
  ⟨⟨"insurance-act-1938", "2", "(13BB)"⟩, ⟨"companies-act-2013", "410", ""⟩, "section 410 of the Companies Act, 2013"⟩,
  ⟨⟨"insurance-act-1938", "2C", "(1)(a)"⟩, ⟨"insurance-act-1938", "2", "(11)(c)"⟩, "sub-clause (c) of clause (11) of section 2"⟩,
  ⟨⟨"insurance-act-1938", "3", "(3)"⟩, ⟨"insurance-act-1938", "2C", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 2C"⟩,
  ⟨⟨"insurance-act-1938", "3", "(5)"⟩, ⟨"insurance-act-1938", "3", "(4)(d)"⟩, "clause (a), clause (d), clause (e), clause (f), clause (g) or clause (i) of sub-section (4)"⟩,
  ⟨⟨"insurance-act-1938", "3", "(5)"⟩, ⟨"insurance-act-1938", "3", "(4)(e)"⟩, "clause (a), clause (d), clause (e), clause (f), clause (g) or clause (i) of sub-section (4)"⟩,
  ⟨⟨"insurance-act-1938", "3", "(5)"⟩, ⟨"insurance-act-1938", "3", "(4)(f)"⟩, "clause (a), clause (d), clause (e), clause (f), clause (g) or clause (i) of sub-section (4)"⟩,
  ⟨⟨"insurance-act-1938", "3", "(5)"⟩, ⟨"insurance-act-1938", "3", "(4)(g)"⟩, "clause (a), clause (d), clause (e), clause (f), clause (g) or clause (i) of sub-section (4)"⟩,
  ⟨⟨"insurance-act-1938", "3", "(5)"⟩, ⟨"insurance-act-1938", "3", "(4)(i)"⟩, "clause (a), clause (d), clause (e), clause (f), clause (g) or clause (i) of sub-section (4)"⟩,
  ⟨⟨"insurance-act-1938", "3", "(5A)"⟩, ⟨"insurance-act-1938", "3", "(4)(b)"⟩, "clause (b), (c), (j) or (k) of sub-section (4)"⟩,
  ⟨⟨"insurance-act-1938", "3", "(5A)"⟩, ⟨"insurance-act-1938", "3", "(4)(c)"⟩, "clause (b), (c), (j) or (k) of sub-section (4)"⟩,
  ⟨⟨"insurance-act-1938", "3", "(5A)"⟩, ⟨"insurance-act-1938", "3", "(4)(j)"⟩, "clause (b), (c), (j) or (k) of sub-section (4)"⟩,
  ⟨⟨"insurance-act-1938", "3", "(5A)"⟩, ⟨"insurance-act-1938", "3", "(4)(k)"⟩, "clause (b), (c), (j) or (k) of sub-section (4)"⟩,
  ⟨⟨"insurance-act-1938", "3", "(5B)"⟩, ⟨"insurance-act-1938", "3", "(5D)"⟩, "sub-section (5D)"⟩,
  ⟨⟨"insurance-act-1938", "3", "(5C)"⟩, ⟨"insurance-act-1938", "3", "(4)(d)"⟩, "clause (a), clause (d), clause (e), clause (f), clause (g) or clause (i) of sub-section (4)"⟩,
  ⟨⟨"insurance-act-1938", "3", "(5C)"⟩, ⟨"insurance-act-1938", "3", "(4)(e)"⟩, "clause (a), clause (d), clause (e), clause (f), clause (g) or clause (i) of sub-section (4)"⟩,
  ⟨⟨"insurance-act-1938", "3", "(5C)"⟩, ⟨"insurance-act-1938", "3", "(4)(f)"⟩, "clause (a), clause (d), clause (e), clause (f), clause (g) or clause (i) of sub-section (4)"⟩,
  ⟨⟨"insurance-act-1938", "3", "(5C)"⟩, ⟨"insurance-act-1938", "3", "(4)(g)"⟩, "clause (a), clause (d), clause (e), clause (f), clause (g) or clause (i) of sub-section (4)"⟩,
  ⟨⟨"insurance-act-1938", "3", "(5C)"⟩, ⟨"insurance-act-1938", "3", "(4)(i)"⟩, "clause (a), clause (d), clause (e), clause (f), clause (g) or clause (i) of sub-section (4)"⟩,
  ⟨⟨"insurance-act-1938", "3", "(5C)"⟩, ⟨"insurance-act-1938", "53", "(2)"⟩, "sub-section (2) of section 53"⟩,
  ⟨⟨"insurance-act-1938", "6", "(1)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "2C", ""⟩, "clause (c) of sub-section (1) of section 2C"⟩,
  ⟨⟨"insurance-act-1938", "6", "(2)"⟩, ⟨"insurance-act-1938", "2C", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 2C"⟩,
  ⟨⟨"insurance-act-1938", "6A", "(2)(b)(i)"⟩, ⟨"companies-act-2013", "56", ""⟩, "section 56 of the Companies Act, 2013"⟩,
  ⟨⟨"insurance-act-1938", "14", "(1)(b)"⟩, ⟨"insurance-act-1938", "14", "(a)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"insurance-act-1938", "14", "(3)"⟩, ⟨"insurance-act-1938", "14", "(1)(a)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"insurance-act-1938", "14", "(3)"⟩, ⟨"insurance-act-1938", "14", "(1)(c)"⟩, "clauses (a), (b) and (c) of sub-section (1)"⟩,
  ⟨⟨"insurance-act-1938", "22", "(1)"⟩, ⟨"insurance-act-1938", "13", "(4)"⟩, "sub-sections (1) and (4) of section 13"⟩,
  ⟨⟨"insurance-act-1938", "35", "(2)(e)"⟩, ⟨"insurance-act-1938", "35", "(b)"⟩, "clauses (b), (c) and (d)"⟩,
  ⟨⟨"insurance-act-1938", "35", "(2)(e)"⟩, ⟨"insurance-act-1938", "35", "(d)"⟩, "clauses (b), (c) and (d)"⟩,
  ⟨⟨"insurance-act-1938", "36", ""⟩, ⟨"insurance-act-1938", "35", "(3)"⟩, "sub-section (3) of section 35"⟩,
  ⟨⟨"insurance-act-1938", "48B", "(1)"⟩, ⟨"insurance-act-1938", "2C", "(1)(ba)"⟩, "clause (ba) of sub-section (1) of section 2C"⟩,
  ⟨⟨"insurance-act-1938", "52B", "(3)"⟩, ⟨"insurance-act-1938", "52B", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"insurance-act-1938", "52BB", "(5)"⟩, ⟨"insurance-act-1938", "52BB", "(4)(b)"⟩, "clause (a) or clause (b) of sub-section (4)"⟩,
  ⟨⟨"insurance-act-1938", "53", "(1)"⟩, ⟨"companies-act-2013", "408", ""⟩, "sub-section (1) of section 408 of the Companies Act, 2013"⟩,
  ⟨⟨"insurance-act-1938", "55", "(3)"⟩, ⟨"companies-act-2013", "468", ""⟩, "section 468 of the Companies Act, 2013"⟩,
  ⟨⟨"insurance-act-1938", "63", "(a)"⟩, ⟨"insurance-act-1938", "63", "(f)"⟩, "clause (f)"⟩,
  ⟨⟨"insurance-act-1938", "64K", "(3)"⟩, ⟨"insurance-act-1938", "13", "(4)"⟩, "sub-sections (1) and (4) of section 13"⟩,
  ⟨⟨"insurance-act-1938", "64K", "(6)"⟩, ⟨"insurance-act-1938", "64K", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"insurance-act-1938", "64UM", "(1)(a)"⟩, ⟨"insurance-act-1938", "64UM", "(b)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"insurance-act-1938", "64UM", "(3)"⟩, ⟨"insurance-act-1938", "64UM", "(1)(b)"⟩, "clause (a) and clause (b) of sub-section (1)"⟩,
  ⟨⟨"insurance-act-1938", "64VC", "(2)"⟩, ⟨"insurance-act-1938", "64VC", "(1)(a)(1)"⟩, "sub-clause (1) of clause (a) of sub-section (1)"⟩,
  ⟨⟨"insurance-act-1938", "64VC", "(2)"⟩, ⟨"insurance-act-1938", "27B", ""⟩, "Sections 3A, 27B, 28B, 33"⟩,
  ⟨⟨"insurance-act-1938", "64VC", "(2)"⟩, ⟨"insurance-act-1938", "28B", ""⟩, "Sections 3A, 27B, 28B, 33"⟩,
  ⟨⟨"insurance-act-1938", "64VC", "(2)(ea)"⟩, ⟨"insurance-act-1938", "10", "(2AA)"⟩, "sub-section (1) and sub-section (2AA) of section 10"⟩,
  ⟨⟨"insurance-act-1938", "64VC", "(2)(ga)"⟩, ⟨"insurance-act-1938", "14", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 14"⟩,
  ⟨⟨"insurance-act-1938", "64VC", "(2)(ie)"⟩, ⟨"insurance-act-1938", "35", "(3)(b)"⟩, "clauses (b) and (c) of sub-section (3) of section 35"⟩,
  ⟨⟨"insurance-act-1938", "64VC", "(2)(ie)"⟩, ⟨"insurance-act-1938", "35", "(3)(c)"⟩, "clauses (b) and (c) of sub-section (3) of section 35"⟩,
  ⟨⟨"insurance-act-1938", "64VC", "(2)(qa)"⟩, ⟨"insurance-act-1938", "42D", "(6)(viii)"⟩, "clause (viii) of sub-section (6) of section 42D"⟩,
  ⟨⟨"insurance-act-1938", "64VC", "(2)(vba)"⟩, ⟨"insurance-act-1938", "48B", "(3)"⟩, "sub-section (3) of section 48B"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 8 := by decide +kernel

end IndiaLaw.Corpus.R.InsuranceAct1938
