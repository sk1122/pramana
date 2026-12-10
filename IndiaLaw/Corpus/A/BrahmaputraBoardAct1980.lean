import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BrahmaputraBoardAct1980
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)"]),
    ("4", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(4)", "(5)", "(6)", "(7)", "(7)(a)", "(8)", "(9)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(2)", "(3)", "(4)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)", "(3)"]),
    ("13", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(2)", "(3)"]),
    ("14", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("15", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("16", ["(1)", "(2)", "(3)"]),
    ("17", ["(1)", "(2)"]),
    ("18", [""]),
    ("19", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)"]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("24", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)"]),
    ("25", [""]),
    ("26", [""]),
    ("27", ["(1)", "(2)"]),
    ("28", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)"]),
    ("29", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)"]),
    ("30", ["", "(ii)"])]


/-- Brahmaputra Board Act, 1980: every section's subdivision paths. Source: India Code the-brahmaputra-board-act-1980. -/
def index : ActIndex := {
  id := "brahmaputra-board-act-1980", title := "Brahmaputra Board Act, 1980",
  sections := s1}

theorem section_count : index.sections.length = 30 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BrahmaputraBoardAct1980
