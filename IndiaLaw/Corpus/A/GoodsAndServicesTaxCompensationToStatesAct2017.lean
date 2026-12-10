import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.GoodsAndServicesTaxCompensationToStatesAct2017
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(g)(i)", "(1)(g)(ii)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(m)(i)", "(1)(n)", "(1)(o)", "(1)(p)", "(1)(q)", "(1)(r)", "(2)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(a)#2", "(1)(b)#2", "(1)(c)#2", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(b)(i)", "(3)(b)(ii)", "(3)(c)", "(4)", "(4)(a)", "(4)(b)", "(4)(b)(i)", "(4)(b)(ii)", "(4)(c)", "(5)", "(6)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["", "(a)", "(a)(i)", "(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("10", ["(1)", "(2)", "(3)", "(3A)", "(4)", "(5)"]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"]),
    ("13", [""]),
    ("14", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(2)(iv)(a)", "(2)(iv)(b)", "(2)(iv)(c)", "(2)(iv)(d)", "(2)(iv)(e)", "(2)(iv)(f)", "(2)(iv)(g)", "(2)(iv)(h)"])]


/-- Goods and Services Tax Compensation to States Act, 2017: every section's subdivision paths. Source: India Code the-goods-and-services-tax-compensation-to-states-act-2017. -/
def index : ActIndex := {
  id := "goods-and-services-tax-compensation-to-states-act-2017", title := "Goods and Services Tax Compensation to States Act, 2017",
  sections := s1}

theorem section_count : index.sections.length = 14 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.GoodsAndServicesTaxCompensationToStatesAct2017
