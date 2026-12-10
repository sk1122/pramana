import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CodeOnSocialSecurity2020
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.InsuranceRegulatoryAndDevelopmentAuthorityAct1999
import IndiaLaw.Corpus.A.LimitationAct1963
import IndiaLaw.Corpus.A.RailwaysAct1989
import IndiaLaw.Corpus.A.RevenueRecoveryAct1890

namespace IndiaLaw.Corpus.R.CodeOnSocialSecurity2020
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CodeOnSocialSecurity2020.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.InsuranceRegulatoryAndDevelopmentAuthorityAct1999.index, IndiaLaw.Corpus.A.LimitationAct1963.index, IndiaLaw.Corpus.A.RailwaysAct1989.index, IndiaLaw.Corpus.A.RevenueRecoveryAct1890.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"code-on-social-security-2020", "14", "(6)"⟩, ⟨"code-on-social-security-2020", "14", "(5)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"code-on-social-security-2020", "56", "(4)"⟩, ⟨"code-on-social-security-2020", "56", "(6)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"code-on-social-security-2020", "56", "(8)"⟩, ⟨"code-on-social-security-2020", "1", "(5)"⟩, "sub-section (5)"⟩,
  ⟨⟨"code-on-social-security-2020", "77", "(3)(a)"⟩, ⟨"code-on-social-security-2020", "76", "(1)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"code-on-social-security-2020", "125", "(1)(a)"⟩, ⟨"code-on-social-security-2020", "125", "(3)(b)"⟩, "clause (a) and clause (b)"⟩,
  ⟨⟨"code-on-social-security-2020", "133", "(b)(iii)"⟩, ⟨"code-on-social-security-2020", "133", "(a)(i)"⟩, "clauses (d), (f), (i), (k), (l) or (o)"⟩,
  ⟨⟨"code-on-social-security-2020", "141", "(2)"⟩, ⟨"code-on-social-security-2020", "141", "(1)(ii)"⟩, "clauses (i), (ii) and (iii)"⟩,
  ⟨⟨"code-on-social-security-2020", "141", "(2)"⟩, ⟨"code-on-social-security-2020", "141", "(1)(iii)"⟩, "clauses (i), (ii) and (iii)"⟩,
  ⟨⟨"code-on-social-security-2020", "154", "(2)(e)"⟩, ⟨"code-on-social-security-2020", "53", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"code-on-social-security-2020", "154", "(2)(e)"⟩, ⟨"code-on-social-security-2020", "53", "(5)"⟩, "sub-section (5)"⟩,
  ⟨⟨"code-on-social-security-2020", "154", "(2)(g)"⟩, ⟨"code-on-social-security-2020", "55", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"code-on-social-security-2020", "154", "(2)(o)"⟩, ⟨"code-on-social-security-2020", "105", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"code-on-social-security-2020", "155", "(2)(e)"⟩, ⟨"code-on-social-security-2020", "4", "(1)(d)"⟩, "clause (d) of sub-section (1)"⟩,
  ⟨⟨"code-on-social-security-2020", "155", "(2)(e)"⟩, ⟨"code-on-social-security-2020", "4", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"code-on-social-security-2020", "155", "(2)(f)"⟩, ⟨"code-on-social-security-2020", "5", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"code-on-social-security-2020", "155", "(2)(l)"⟩, ⟨"code-on-social-security-2020", "23", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"code-on-social-security-2020", "155", "(2)(l)"⟩, ⟨"code-on-social-security-2020", "23", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"code-on-social-security-2020", "155", "(2)(zj)"⟩, ⟨"code-on-social-security-2020", "93", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"code-on-social-security-2020", "156", "(2)(b)"⟩, ⟨"code-on-social-security-2020", "6", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"code-on-social-security-2020", "157", "(2)(d)"⟩, ⟨"code-on-social-security-2020", "24", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"code-on-social-security-2020", "157", "(2)(i)"⟩, ⟨"code-on-social-security-2020", "37", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"code-on-social-security-2020", "157", "(2)(j)"⟩, ⟨"code-on-social-security-2020", "39", "(6)"⟩, "sub-section (6)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"code-on-social-security-2020", "2", "(40)"⟩, ⟨"code-on-social-security-2020", "2", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"code-on-social-security-2020", "8", "(1)(a)(i)"⟩, ⟨"code-on-social-security-2020", "8", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"code-on-social-security-2020", "8", "(2)(c)"⟩, ⟨"code-on-social-security-2020", "8", "(b)"⟩, "clauses (b) and (c)"⟩,
  ⟨⟨"code-on-social-security-2020", "8", "(4)(a)"⟩, ⟨"code-on-social-security-2020", "8", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"code-on-social-security-2020", "24", "(7)"⟩, ⟨"code-on-social-security-2020", "24", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"code-on-social-security-2020", "37", "(6)(i)"⟩, ⟨"code-on-social-security-2020", "37", "(a)(i)"⟩, "sub-clause (i) of clause (a)"⟩,
  ⟨⟨"code-on-social-security-2020", "37", "(6)(i)"⟩, ⟨"code-on-social-security-2020", "37", "(ii)"⟩, "sub-clause (ii)"⟩,
  ⟨⟨"code-on-social-security-2020", "39", "(3)"⟩, ⟨"code-on-social-security-2020", "39", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"code-on-social-security-2020", "39", "(5)"⟩, ⟨"code-on-social-security-2020", "39", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"code-on-social-security-2020", "41", "(10)"⟩, ⟨"code-on-social-security-2020", "131", ""⟩, "sections 129 to 132"⟩,
  ⟨⟨"code-on-social-security-2020", "42", "(2)"⟩, ⟨"code-on-social-security-2020", "131", ""⟩, "sections 129 to 132"⟩,
  ⟨⟨"code-on-social-security-2020", "53", "(1)(a)"⟩, ⟨"code-on-social-security-2020", "2", "(f)"⟩, "clause (f) of section 2"⟩,
  ⟨⟨"code-on-social-security-2020", "54", ""⟩, ⟨"code-on-social-security-2020", "54", "(A)"⟩, "clause (A)"⟩,
  ⟨⟨"code-on-social-security-2020", "54", "(b)(iii)"⟩, ⟨"code-on-social-security-2020", "54", "(A)"⟩, "clause (A)"⟩,
  ⟨⟨"code-on-social-security-2020", "76", "(1)(c)(i)"⟩, ⟨"code-on-social-security-2020", "76", "(ii)"⟩, "sub-clause (ii)"⟩,
  ⟨⟨"code-on-social-security-2020", "84", "(5)"⟩, ⟨"code-on-social-security-2020", "76", "(4)(ii)"⟩, "clause (ii) of sub-section (4) of section 76"⟩,
  ⟨⟨"code-on-social-security-2020", "103", "(1)"⟩, ⟨"code-on-social-security-2020", "123", "(d)"⟩, "clause (d) of section 123"⟩,
  ⟨⟨"code-on-social-security-2020", "110", "(1)(a)"⟩, ⟨"code-on-social-security-2020", "109", "(3)(iv)"⟩, "clause (iv) of sub-section (3) of section 109"⟩,
  ⟨⟨"code-on-social-security-2020", "114", "(6)"⟩, ⟨"code-on-social-security-2020", "6", "(2)(d)"⟩, "clauses (c) and (d) of sub-section (2) of section 6"⟩,
  ⟨⟨"code-on-social-security-2020", "129", "(1)"⟩, ⟨"code-on-social-security-2020", "131", ""⟩, "sections 130 to 132"⟩,
  ⟨⟨"code-on-social-security-2020", "130", "(2)"⟩, ⟨"code-on-social-security-2020", "131", ""⟩, "sections 129 to 132"⟩,
  ⟨⟨"code-on-social-security-2020", "133", "(b)(ii)"⟩, ⟨"code-on-social-security-2020", "133", "(g)"⟩, "clause (g)"⟩,
  ⟨⟨"code-on-social-security-2020", "133", "(b)(iii)"⟩, ⟨"code-on-social-security-2020", "133", "(d)"⟩, "clauses (d), (f), (i), (k), (l) or (o)"⟩,
  ⟨⟨"code-on-social-security-2020", "133", "(b)(iii)"⟩, ⟨"code-on-social-security-2020", "133", "(f)"⟩, "clauses (d), (f), (i), (k), (l) or (o)"⟩,
  ⟨⟨"code-on-social-security-2020", "133", "(b)(iii)"⟩, ⟨"code-on-social-security-2020", "133", "(k)"⟩, "clauses (d), (f), (i), (k), (l) or (o)"⟩,
  ⟨⟨"code-on-social-security-2020", "133", "(b)(iii)"⟩, ⟨"code-on-social-security-2020", "133", "(l)"⟩, "clauses (d), (f), (i), (k), (l) or (o)"⟩,
  ⟨⟨"code-on-social-security-2020", "133", "(b)(iii)"⟩, ⟨"code-on-social-security-2020", "133", "(o)"⟩, "clauses (d), (f), (i), (k), (l) or (o)"⟩,
  ⟨⟨"code-on-social-security-2020", "133", "(b)(iv)"⟩, ⟨"code-on-social-security-2020", "133", "(c)"⟩, "clauses (b), (c), (e), (h), (j), (m), (n), (p) or (q)"⟩,
  ⟨⟨"code-on-social-security-2020", "133", "(b)(iv)"⟩, ⟨"code-on-social-security-2020", "133", "(e)"⟩, "clauses (b), (c), (e), (h), (j), (m), (n), (p) or (q)"⟩,
  ⟨⟨"code-on-social-security-2020", "133", "(b)(iv)"⟩, ⟨"code-on-social-security-2020", "133", "(h)"⟩, "clauses (b), (c), (e), (h), (j), (m), (n), (p) or (q)"⟩,
  ⟨⟨"code-on-social-security-2020", "133", "(b)(iv)"⟩, ⟨"code-on-social-security-2020", "133", "(j)"⟩, "clauses (b), (c), (e), (h), (j), (m), (n), (p) or (q)"⟩,
  ⟨⟨"code-on-social-security-2020", "133", "(b)(iv)"⟩, ⟨"code-on-social-security-2020", "133", "(m)"⟩, "clauses (b), (c), (e), (h), (j), (m), (n), (p) or (q)"⟩,
  ⟨⟨"code-on-social-security-2020", "133", "(b)(iv)"⟩, ⟨"code-on-social-security-2020", "133", "(n)"⟩, "clauses (b), (c), (e), (h), (j), (m), (n), (p) or (q)"⟩,
  ⟨⟨"code-on-social-security-2020", "133", "(b)(iv)"⟩, ⟨"code-on-social-security-2020", "133", "(p)"⟩, "clauses (b), (c), (e), (h), (j), (m), (n), (p) or (q)"⟩,
  ⟨⟨"code-on-social-security-2020", "133", "(b)(iv)"⟩, ⟨"code-on-social-security-2020", "133", "(q)"⟩, "clauses (b), (c), (e), (h), (j), (m), (n), (p) or (q)"⟩,
  ⟨⟨"code-on-social-security-2020", "141", "(2)"⟩, ⟨"code-on-social-security-2020", "141", "(i)"⟩, "clauses (i), (ii) and (iii)"⟩,
  ⟨⟨"code-on-social-security-2020", "142", "(1)(a)"⟩, ⟨"code-on-social-security-2020", "2", "(v)"⟩, "clause (v) of section 2"⟩,
  ⟨⟨"code-on-social-security-2020", "153", "(v)"⟩, ⟨"code-on-social-security-2020", "5", "(5)"⟩, "sub-section (5) of section 5"⟩,
  ⟨⟨"code-on-social-security-2020", "154", "(2)(b)"⟩, ⟨"code-on-social-security-2020", "37", "(7)(b)"⟩, "clause (b) of sub-section (7) of section 37"⟩,
  ⟨⟨"code-on-social-security-2020", "154", "(2)(f)"⟩, ⟨"code-on-social-security-2020", "56", "(5)(b)"⟩, "clause (b) of sub-section (5) of section 56"⟩,
  ⟨⟨"code-on-social-security-2020", "154", "(2)(q)"⟩, ⟨"code-on-social-security-2020", "122", "(6)(e)"⟩, "clause (e) of sub-section (6) of section 122"⟩,
  ⟨⟨"code-on-social-security-2020", "154", "(2)(r)"⟩, ⟨"code-on-social-security-2020", "123", "(d)"⟩, "clause (d) of section 123"⟩,
  ⟨⟨"code-on-social-security-2020", "155", "(2)(a)"⟩, ⟨"code-on-social-security-2020", "155", "(5)"⟩, "sub-section (5)"⟩,
  ⟨⟨"code-on-social-security-2020", "155", "(2)(b)"⟩, ⟨"code-on-social-security-2020", "155", "(9)"⟩, "clause (9)"⟩,
  ⟨⟨"code-on-social-security-2020", "155", "(2)(b)"⟩, ⟨"code-on-social-security-2020", "155", "(33)(e)"⟩, "sub-clause (e) of clause (33)"⟩,
  ⟨⟨"code-on-social-security-2020", "155", "(2)(d)"⟩, ⟨"code-on-social-security-2020", "155", "(6)"⟩, "sub-section (6)"⟩,
  ⟨⟨"code-on-social-security-2020", "155", "(2)(e)"⟩, ⟨"code-on-social-security-2020", "155", "(4)(a)"⟩, "clause (a) of sub-section (4)"⟩,
  ⟨⟨"code-on-social-security-2020", "155", "(2)(e)"⟩, ⟨"code-on-social-security-2020", "155", "(5)(b)"⟩, "clause (b) of sub-section (5)"⟩,
  ⟨⟨"code-on-social-security-2020", "155", "(2)(g)"⟩, ⟨"code-on-social-security-2020", "7", "(6)(j)"⟩, "clause (j) of sub-section (6) of section 7"⟩,
  ⟨⟨"code-on-social-security-2020", "155", "(2)(h)"⟩, ⟨"code-on-social-security-2020", "9", ""⟩, "sub-section (4) of section 9"⟩,
  ⟨⟨"code-on-social-security-2020", "155", "(2)(s)"⟩, ⟨"code-on-social-security-2020", "155", "(1)(f)"⟩, "clause (f) of sub-section (1)"⟩,
  ⟨⟨"code-on-social-security-2020", "155", "(2)(u)"⟩, ⟨"code-on-social-security-2020", "37", "(7)(a)"⟩, "clause (a) of sub-section (7) of section 37"⟩,
  ⟨⟨"code-on-social-security-2020", "155", "(2)(zq)"⟩, ⟨"code-on-social-security-2020", "155", "(1)(b)"⟩, "clause (b), of sub-section (1)"⟩,
  ⟨⟨"code-on-social-security-2020", "155", "(2)(zr)"⟩, ⟨"code-on-social-security-2020", "114", "(7)(i)"⟩, "clause (i) of sub-section (7) of section 114"⟩,
  ⟨⟨"code-on-social-security-2020", "156", "(2)(a)"⟩, ⟨"code-on-social-security-2020", "156", "(9)"⟩, "sub-section (9)"⟩,
  ⟨⟨"code-on-social-security-2020", "156", "(2)(a)"⟩, ⟨"code-on-social-security-2020", "156", "(12)"⟩, "sub-section (12)"⟩,
  ⟨⟨"code-on-social-security-2020", "156", "(2)(b)"⟩, ⟨"code-on-social-security-2020", "7", "(5)(c)"⟩, "clause (c) of sub-section (5) of section 7"⟩,
  ⟨⟨"code-on-social-security-2020", "157", "(2)(a)"⟩, ⟨"code-on-social-security-2020", "157", "(4)(b)"⟩, "clause (b) of sub-section (4)"⟩,
  ⟨⟨"code-on-social-security-2020", "157", "(2)(c)"⟩, ⟨"code-on-social-security-2020", "157", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"code-on-social-security-2020", "157", "(2)(c)"⟩, ⟨"code-on-social-security-2020", "157", "(8)(a)"⟩, "clause (a) of sub-section (8)"⟩,
  ⟨⟨"code-on-social-security-2020", "157", "(2)(e)"⟩, ⟨"code-on-social-security-2020", "157", "(7)"⟩, "sub-section (7)"⟩,
  ⟨⟨"code-on-social-security-2020", "157", "(2)(f)"⟩, ⟨"code-on-social-security-2020", "157", "(1)(c)"⟩, "clause (c) of sub-section (1)"⟩,
  ⟨⟨"code-on-social-security-2020", "157", "(2)(i)"⟩, ⟨"code-on-social-security-2020", "157", "(4)(b)"⟩, "clause (b) of sub-section (4)"⟩,
  ⟨⟨"code-on-social-security-2020", "157", "(2)(j)"⟩, ⟨"code-on-social-security-2020", "157", "(3)(c)"⟩, "clause (c) of sub-section (3)"⟩,
  ⟨⟨"code-on-social-security-2020", "157", "(2)(k)"⟩, ⟨"code-on-social-security-2020", "44", "/expl1"⟩, "clause (c) of the Explanation to section 44"⟩,
  ⟨⟨"code-on-social-security-2020", "157", "(2)(m)"⟩, ⟨"code-on-social-security-2020", "123", "(d)"⟩, "clause (d) of section 123"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 5 := by decide +kernel

end IndiaLaw.Corpus.R.CodeOnSocialSecurity2020
