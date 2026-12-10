import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalCapitalRegionPlanningBoardAct1985
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)"]),
    ("3", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(f)", "(3)(g)", "(3)(h)", "(4)"]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["", "(a)"]),
    ("7", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("8", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("9", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("10", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)"]),
    ("11", [""]),
    ("12", ["(1)", "(2)", "(3)"]),
    ("13", ["(1)", "(2)"]),
    ("14", ["(1)", "(2)", "(3)", "(4)"]),
    ("15", ["(1)", "(2)"]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(f)"]),
    ("18", [""]),
    ("19", ["(1)", "(2)", "(3)"]),
    ("20", [""]),
    ("21", ["(1)", "(2)"]),
    ("22", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", ["(1)", "(2)"]),
    ("30", ["(1)", "(2)"]),
    ("31", ["(1)", "(2)"]),
    ("32", [""]),
    ("33", [""]),
    ("34", [""]),
    ("35", [""]),
    ("36", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)"]),
    ("37", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("38", [""]),
    ("39", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("40", [""]),
    ("41", ["(1)", "(2)", "(2)(ii)", "(2)(ii)(iii)", "(2)(ii)(iv)", "(2)(ii)(ii)"])]


/-- National Capital Region Planning Board Act, 1985: every section's subdivision paths. Source: India Code the-national-capital-region-planning-board-act-1985. -/
def index : ActIndex := {
  id := "national-capital-region-planning-board-act-1985", title := "National Capital Region Planning Board Act, 1985",
  sections := s1}

theorem section_count : index.sections.length = 41 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NationalCapitalRegionPlanningBoardAct1985
