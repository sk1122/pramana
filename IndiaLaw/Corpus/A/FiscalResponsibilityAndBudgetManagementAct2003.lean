import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.FiscalResponsibilityAndBudgetManagementAct2003
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(a)(i)", "(a)(ii)", "(b)", "(bc)", "(c)", "(ca)", "(cb)", "(d)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1A)", "(1B)", "(2)", "(3)", "(3)(ii)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(d)", "(5)", "(6)", "(6)(a)", "(6)(b)", "(6)(c)", "(6)(c)(i)", "(6)(c)(ii)", "(7)"]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(1)(b)(i)", "(1)(b)(ii)", "(1)(c)", "(1)(d)", "(2)", "(3)", "(4)", "(5)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)"]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(1A)", "(2)", "(2)(i)", "(2)(ii)"]),
    ("7A", [""]),
    ("8", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(ba)", "(2)(c)", "(2)(d)", "(2)(da)", "(2)(e)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(e)", "(2)(f)"])]


/-- Fiscal Responsibility and Budget Management Act, 2003: every section's subdivision paths. Source: India Code the-fiscal-responsibility-and-budget-management-act-2003. -/
def index : ActIndex := {
  id := "fiscal-responsibility-and-budget-management-act-2003", title := "Fiscal Responsibility and Budget Management Act, 2003",
  sections := s1}

theorem section_count : index.sections.length = 14 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.FiscalResponsibilityAndBudgetManagementAct2003
