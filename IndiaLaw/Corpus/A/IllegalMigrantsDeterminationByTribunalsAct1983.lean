import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IllegalMigrantsDeterminationByTribunalsAct1983
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(c)(i)", "(1)(d)", "(1)(e)", "(1)(f)", "(2)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(3)", "(4)", "(5)"]),
    ("8A", ["(1)", "(2)", "(3)"]),
    ("9", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("12", ["(1)", "(2)", "(3)", "(4)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)", "(10)"]),
    ("16", ["(1)", "(2)", "(3)"]),
    ("17", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", ["(1)", "(2)"]),
    ("21", ["", "(a)", "(b)"]),
    ("21A", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", ["", "(a)"]),
    ("26", [""]),
    ("27", ["(1)", "(2)"]),
    ("28", ["(1)", "(2)", "(2)(a)", "(2)(aa)", "(2)(b)", "(2)(c)", "(2)(ca)", "(2)(d)", "(3)"]),
    ("29", ["(1)", "(2)"])]


/-- Illegal Migrants Determination by Tribunals Act, 1983: every section's subdivision paths. Source: India Code the-illegal-migrants-determination-by-tribunals-act-1983. -/
def index : ActIndex := {
  id := "illegal-migrants-determination-by-tribunals-act-1983", title := "Illegal Migrants Determination by Tribunals Act, 1983",
  sections := s1}

theorem section_count : index.sections.length = 31 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["1", "8"] := by decide +kernel

end IndiaLaw.Corpus.A.IllegalMigrantsDeterminationByTribunalsAct1983
