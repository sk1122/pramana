import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.TechnologyDevelopmentBoardAct1995
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("3", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(d)", "(4)", "(5)", "(6)", "(6)(a)", "(6)(b)", "(6)(c)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["", "(a)", "(b)", "(c)"]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(2)(a)", "(2)(b)"]),
    ("10", ["", "(a)", "(b)", "(c)"]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(3)", "(4)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)"]),
    ("16", ["(1)", "(2)"]),
    ("17", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)"]),
    ("22", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("23", [""])]


/-- Technology Development Board Act, 1995: every section's subdivision paths. Source: India Code the-technology-development-board-act-1995. -/
def index : ActIndex := {
  id := "technology-development-board-act-1995", title := "Technology Development Board Act, 1995",
  sections := s1}

theorem section_count : index.sections.length = 23 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.TechnologyDevelopmentBoardAct1995
