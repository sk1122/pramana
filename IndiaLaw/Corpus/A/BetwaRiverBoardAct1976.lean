import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BetwaRiverBoardAct1976
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)"]),
    ("4", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(4)", "(5)"]),
    ("5", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)", "(5)"]),
    ("6", ["", "(a)", "(b)", "(c)"]),
    ("7", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)"]),
    ("8", ["(1)", "(2)"]),
    ("9", [""]),
    ("10", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("11", ["(1)", "(1)(i)", "(1)(ii)", "(1)(iii)", "(2)"]),
    ("12", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("13", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)"]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(2)"]),
    ("22", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)"]),
    ("23", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("24", [""])]


/-- Betwa River Board Act, 1976: every section's subdivision paths. Source: India Code the-betwa-river-board-act-1976. -/
def index : ActIndex := {
  id := "betwa-river-board-act-1976", title := "Betwa River Board Act, 1976",
  sections := s1}

theorem section_count : index.sections.length = 24 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BetwaRiverBoardAct1976
