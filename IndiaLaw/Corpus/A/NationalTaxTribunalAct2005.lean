import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalTaxTribunalAct2005
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)", "(p)", "(q)", "(r)", "(s)", "(t)", "(u)", "(v)", "(w)", "(x)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("6", ["(1)", "(2)", "(2)(a)"]),
    ("7", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("8", ["", "(a)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(3)"]),
    ("11", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("12", ["(1)", "(2)", "(3)", "(4)"]),
    ("13", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("14", ["(1)", "(2)", "(3)"]),
    ("15", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(3)(a)", "(3)(a)(i)", "(4)"]),
    ("16", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(4)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", [""]),
    ("20", ["", "(a)"]),
    ("21", ["", "(a)", "(b)"]),
    ("22", [""]),
    ("23", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", ["(1)", "(2)"]),
    ("28", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"]),
    ("29", [""]),
    ("30", ["", "(i)", "(ii)", "(iii)", "(1)", "(2)", "(3)", "(3)(iv)", "(3)(iv)(v)", "(3)(iv)(vi)", "(3)(iv)(vii)", "(3)(iv)(i)", "(3)(iv)(ii)", "(3)(iv)(i)#2", "(3)(iv)(ii)#2", "(3)(a)", "(3)(b)"])]


/-- National Tax Tribunal Act, 2005: every section's subdivision paths. Source: India Code the-national-tax-tribunal-act-2005. -/
def index : ActIndex := {
  id := "national-tax-tribunal-act-2005", title := "National Tax Tribunal Act, 2005",
  sections := s1}

theorem section_count : index.sections.length = 30 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NationalTaxTribunalAct2005
