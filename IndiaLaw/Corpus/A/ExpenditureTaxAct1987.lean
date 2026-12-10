import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ExpenditureTaxAct1987
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(8)(a)", "(9)", "(9A)", "(10)", "(10)(a)"]),
    ("3", ["", "(a)", "(b)", "(b)(i)"]),
    ("4", ["", "(a)"]),
    ("5", ["", "(a)", "(a)(i)", "(a)(ii)", "(a)(iii)", "(a)(iv)", "(a)#2", "(1)", "(2)", "(2)(a)", "(3)"]),
    ("7", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(3)", "(4)"]),
    ("8", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("9", ["(1)", "(2)"]),
    ("10", ["", "(a)"]),
    ("11", ["", "(a)"]),
    ("12", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(a)(i)", "(4)", "(5)", "(6)", "(7)"]),
    ("13", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(b)(i)", "(3)", "(4)"]),
    ("14", [""]),
    ("15", ["", "(a)", "(a)(i)"]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(3)", "(4)", "(7)"]),
    ("22", ["(1)", "(2)", "(3)", "(4)", "(4A)", "(5)"]),
    ("23", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("24", [""]),
    ("25", ["", "(i)"]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", ["(1)", "(2)"]),
    ("31", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(3)", "(4)"]),
    ("32", [""])]


/-- Expenditure Tax Act, 1987: every section's subdivision paths. Source: India Code the-expenditure-tax-act-1987. -/
def index : ActIndex := {
  id := "expenditure-tax-act-1987", title := "Expenditure Tax Act, 1987",
  sections := s1}

theorem section_count : index.sections.length = 31 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["21"] := by decide +kernel

end IndiaLaw.Corpus.A.ExpenditureTaxAct1987
