import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.InsuranceAct1938
import IndiaLaw.Corpus.A.InsuranceRegulatoryAndDevelopmentAuthorityAct1999
import IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019
import IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005

namespace IndiaLaw.Corpus.R.InsuranceRegulatoryAndDevelopmentAuthorityAct1999
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.InsuranceAct1938.index, IndiaLaw.Corpus.A.InsuranceRegulatoryAndDevelopmentAuthorityAct1999.index, IndiaLaw.Corpus.A.InternationalFinancialServicesCentresAuthorityAct2019.index, IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(d)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "3", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(c)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "3", "(3)"⟩, "sub-section (3)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "6", "(2)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "6", "(1)(d)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "6", "(2)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "6", "(1)(e)"⟩, "clause (d) or clause (e) of sub-section (1)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "14", "(2)(n)"⟩, ⟨"insurance-act-1938", "102", ""⟩, "section 102 of the Insurance Act, 1938"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "24", "(2)(c)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "14", "(2)(q)"⟩, "clause (q) of sub-section (2) of section 14"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", ""⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "2", "(5B)"⟩, "clause (5B) of section 2"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", ""⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "2B", ""⟩, "section 2B"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", ""⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "27A", ""⟩, "sections 27, 27A, 27B, 31, 32A, 40A, 48B, 64F, 64G, 64"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", ""⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "27B", ""⟩, "sections 27, 27A, 27B, 31, 32A, 40A, 48B, 64F, 64G, 64"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", ""⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32A", ""⟩, "sections 27, 27A, 27B, 31, 32A, 40A, 48B, 64F, 64G, 64"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", ""⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "40A", ""⟩, "sections 27, 27A, 27B, 31, 32A, 40A, 48B, 64F, 64G, 64"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", ""⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "48B", ""⟩, "sections 27, 27A, 27B, 31, 32A, 40A, 48B, 64F, 64G, 64"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(5B)"⟩, "clause (5B)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "2B", ""⟩, "section 2B"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(c)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(7)"⟩, "clause (7)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(d)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(14)"⟩, "clause (14)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(d)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "2B", ""⟩, "Section 2B"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(d)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "2C", ""⟩, "Section 2C"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(c)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(2A)"⟩, "sub-section (2A)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(e)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(5C)"⟩, "sub-section (5C)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(e)(i)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(j)"⟩, "clause (h) or clause (i) or clause (j)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(f)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(5D)"⟩, "sub-section (5D)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(g)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(7)"⟩, "sub-section (7)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(g)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "3A", ""⟩, "Section 3A"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(d)(i)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "6A", ""⟩, "Section 6A"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(a)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(a)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(i)"⟩, "sub-clause (i)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(a)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(ii)"⟩, "sub-clause (ii)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(11)"⟩, "sub-section (11)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(b)(ii)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "6A", ""⟩, "section 6A"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(1)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "2", "(7A)(b)"⟩, "sub-clause (b) of clause (7A) of section 2"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(2)(a)(i)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "2", "(9)(c)"⟩, "sub-clause (c) of clause (9) of section 2"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(2)(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(1A)"⟩, "sub-sections (1A), (1B), (1C), (1D) and (1E)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(2)(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(1B)"⟩, "sub-sections (1A), (1B), (1C), (1D) and (1E)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(2)(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(1C)"⟩, "sub-sections (1A), (1B), (1C), (1D) and (1E)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(2)(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(1D)"⟩, "sub-sections (1A), (1B), (1C), (1D) and (1E)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(2)(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32", "(1E)"⟩, "sub-sections (1A), (1B), (1C), (1D) and (1E)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "33", "(a)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "33", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "33", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "33", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "34", "(a)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "34", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "34", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "34", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "35", "(1)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "27A", ""⟩, "sections 27, 27A and 27B"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "35", "(1)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "27B", ""⟩, "sections 27, 27A and 27B"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "38", "(a)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "38", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "38", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "38", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "38", "(c)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "38", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "39", ""⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32B", ""⟩, "section 32B"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "40", "(6)(a)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "40", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "40", "(9)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "40", "(6)(b)"⟩, "clause (b) of sub-section (6)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "42", "(a)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "42", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42", "(5)"⟩, "sub-sections (5) and (7)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "42", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42", "(7)"⟩, "sub-sections (5) and (7)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "43", "(a)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "43", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "43", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "43", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(b)(ii)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "40A", ""⟩, "section 40A"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(4)(b)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (4)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(4)(c)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (4)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(4)(d)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (4)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(4)(e)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (4)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(4)(f)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (4)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(c)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(3A)"⟩, "sub-section (3A)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(g)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42A", ""⟩, "Section 42A"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42C", ""⟩, "section 42C"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(1)(a)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42", "(4)"⟩, "sub-section (4) of section 42"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(3)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42", "(4)(b)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (4) of section 42"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(3)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42", "(4)(c)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (4) of section 42"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(3)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42", "(4)(d)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (4) of section 42"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(3)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42", "(4)(e)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (4) of section 42"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "44", "(3)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42", "(4)(f)"⟩, "clauses (b), (c), (d), (e) and (f) of sub-section (4) of section 42"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "45", "(a)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "45", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "45", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "45", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "46", "(a)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "46", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "46", "(a)(i)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "46", "(g)"⟩, "sub-clause (g)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "46", "(a)(ii)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "46", "(f)"⟩, "sub-clause (f)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "46", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "46", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "47", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "47", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "47", "(c)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "47", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "47", "(2B)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "47", "(2A)"⟩, "sub-section (2A)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "47", "(2C)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "47", "(2A)"⟩, "sub-section (2A)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "47", "(2C)(d)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "47", "(6)"⟩, "sub-section (6)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "47", "(2C)(d)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "47", "(1A)"⟩, "sub-section (1A)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "50", "(a)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "50", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "50", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "50", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "51", "(a)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "51", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "51", "(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "51", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(a)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "27A", ""⟩, "section 27 or section 27A or section 27B or section 27C or section 27D"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(a)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "27B", ""⟩, "section 27 or section 27A or section 27B or section 27C or section 27D"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(a)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "27C", ""⟩, "section 27 or section 27A or section 27B or section 27C or section 27D"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(a)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "27D", ""⟩, "section 27 or section 27A or section 27B or section 27C or section 27D"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(a)(ii)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32B", ""⟩, "section 32B"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(a)(ii)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "32C", ""⟩, "section 32C"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(a)(ii)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "27D", ""⟩, "sections 27D"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(a)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "6AA", ""⟩, "sub-section (1) of section 6AA"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(ll)"⟩, "clauses (g) and (ll)"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(b)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "3", "(5E)"⟩, "sub-section (5E) of section 3"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(c)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "3", "(7)"⟩, "sub-section (7) of section 3"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(d)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "3A", ""⟩, "section 3A"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(e)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "6AA", ""⟩, "sub-section (2) of section 6AA"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(f)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "11", "(1A)"⟩, "sub-section (1A) of section 11"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(g)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "13", "(1)"⟩, "sub-section (1) of section 13"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(h)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "13", "(4)"⟩, "sub-section (4) of section 13"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(i)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "27D", ""⟩, "sub-sections (1), (2) and (3) of section 27D"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(j)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "33", "(8)"⟩, "sub-section (8) of section 33"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(k)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42", "(1)"⟩, "sub-section (1) of section 42"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(l)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42", "(3)"⟩, "sub-section (3) of section 42"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(m)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42", "(4)(e)"⟩, "clause (e) of sub-section (4) of section 42"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(n)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42", "(4)(f)"⟩, "clause (f) of sub-section (4) of section 42"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(o)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42", "(4)(g)"⟩, "clause (g) of sub-section (4) of section 42"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(p)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42", "(6)"⟩, "sub-section (6) of section 42"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(q)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42D", ""⟩, "sub-section (1) of section 42D"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(r)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42D", ""⟩, "sub-section (3) of section 42D"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(s)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42D", ""⟩, "clause (e) of sub-section (5) of section 42D"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(t)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42D", ""⟩, "clause (f) of sub-section (5) of section 42D"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(u)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42D", ""⟩, "clause (g) of sub-section (5) of section 42D"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(2)(v)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "42D", ""⟩, "sub-section (7) of section 42D"⟩,
  ⟨⟨"insurance-regulatory-and-development-authority-act-1999", "52", "(3)(i)"⟩, ⟨"insurance-act-1938", "64U", ""⟩, "section 64U of the Insurance Act, 1938"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 37 := by decide +kernel

end IndiaLaw.Corpus.R.InsuranceRegulatoryAndDevelopmentAuthorityAct1999
