import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CoconutDevelopmentBoardAct1979
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(ba)", "(c)", "(d)", "(d)(i)", "(e)", "(f)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(aa)", "(4)(ab)", "(4)(b)", "(4)(c)", "(4)(d)", "(4)(e)", "(4)(f)", "(4)(f)(i)", "(4)(g)", "(4)(h)", "(4)(i)", "(4)(j)", "(4)(k)", "(5)", "(6)", "(7)", "(8)", "(9)", "(9)(a)", "(10)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(1A)", "(1B)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(3)"]),
    ("11", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("12", [""]),
    ("13", ["(1)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)"]),
    ("14", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("15", ["(1)", "(2)", "(3)", "(4)"]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(3)", "(4)"]),
    ("18", [""]),
    ("19", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(da)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(2)(o)"]),
    ("20", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("21", [""])]


/-- Coconut Development Board Act, 1979: every section's subdivision paths. Source: India Code the-coconut-development-board-act-1979. -/
def index : ActIndex := {
  id := "coconut-development-board-act-1979", title := "Coconut Development Board Act, 1979",
  sections := s1}

theorem section_count : index.sections.length = 21 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CoconutDevelopmentBoardAct1979
