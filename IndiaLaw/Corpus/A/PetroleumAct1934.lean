import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PetroleumAct1934
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(bb)", "(bbb)", "(c)", "(d)", "(f)", "(g)", "(h)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)"]),
    ("5", ["(1)", "(2)", "(2)(a)"]),
    ("6", ["", "(a)"]),
    ("7", ["", "(i)"]),
    ("8", ["(1)"]),
    ("9", ["(1)", "(1)(a)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["(1)", "(2)"]),
    ("14", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("15", ["(1)", "(2)", "(3)"]),
    ("16", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["(1)", "(2)", "(3)"]),
    ("20", ["(1)", "(2)", "(3)"]),
    ("21", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)"]),
    ("22", [""]),
    ("23", ["(1)", "(1)(a)", "(2)"]),
    ("24", ["(1)", "(1)(a)", "(2)"]),
    ("25", ["(1)"]),
    ("26", ["(1)", "(2)", "(3)"]),
    ("27", [""]),
    ("28", ["(1)"]),
    ("29", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("30", [""]),
    ("31", ["", "(a)"]),
    ("32", [""])]


/-- Petroleum Act, 1934: every section's subdivision paths. Source: India Code the-petroleum-act-1934. -/
def index : ActIndex := {
  id := "petroleum-act-1934", title := "Petroleum Act, 1934",
  sections := s1}

theorem section_count : index.sections.length = 32 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["1"] := by decide +kernel

end IndiaLaw.Corpus.A.PetroleumAct1934
