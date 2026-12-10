import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.TribunalsReformsAct2026
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)"]),
    ("4", ["", "(a)", "(b)", "(c)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("6", ["(1)", "(2)", "(2)(a)", "(3)", "(4)"]),
    ("7", ["", "(a)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("9", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(3)", "(4)"]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(4)", "(5)", "(6)", "(7)"]),
    ("14", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)"]),
    ("15", ["(1)", "(2)"]),
    ("16", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("17", ["(1)", "(1)(a)", "(2)"]),
    ("18", ["(1)", "(2)", "(3)"]),
    ("19", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("20", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(3)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", ["(1)", "(2)"]),
    ("24", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)", "(3)(a)", "(4)", "(4)(a)", "(4)(b)", "(4)(a)#2", "(4)(b)#2"])]


/-- Tribunals Reforms Act, 2026: every section's subdivision paths. Source: India Code the-tribunals-reforms-act-2026. -/
def index : ActIndex := {
  id := "tribunals-reforms-act-2026", title := "Tribunals Reforms Act, 2026",
  sections := s1}

theorem section_count : index.sections.length = 24 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.TribunalsReformsAct2026
