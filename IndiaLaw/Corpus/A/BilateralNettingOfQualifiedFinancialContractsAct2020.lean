import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BilateralNettingOfQualifiedFinancialContractsAct2020
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(d)(i)", "(1)(e)", "(1)(f)", "(1)(f)(i)", "(1)(f)(ii)", "(1)(f)(iii)", "(1)(g)", "(1)(g)(i)", "(1)(g)(ii)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(k)(i)", "(1)(l)", "(1)(m)", "(1)(n)", "(1)(o)", "(1)(o)(i)", "(1)(o)(ii)", "(1)(o)(iii)", "(1)(o)(iv)", "(1)(o)(v)", "(1)(p)", "(1)(q)", "(2)"]),
    ("3", [""]),
    ("4", ["", "(a)", "(a)(i)", "(b)"]),
    ("5", ["(1)", "(1)(a)", "(2)", "(3)", "(3)(i)", "(4)", "(4)(i)", "(5)"]),
    ("6", ["(1)", "(1)(i)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)"]),
    ("7", ["(1)", "(2)"]),
    ("8", ["", "(a)"]),
    ("9", ["(1)", "(2)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"])]


/-- Bilateral Netting of Qualified Financial Contracts Act, 2020: every section's subdivision paths. Source: India Code the-bilateral-netting-of-qualified-financial-contracts-act-2020. -/
def index : ActIndex := {
  id := "bilateral-netting-of-qualified-financial-contracts-act-2020", title := "Bilateral Netting of Qualified Financial Contracts Act, 2020",
  sections := s1}

theorem section_count : index.sections.length = 11 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BilateralNettingOfQualifiedFinancialContractsAct2020
