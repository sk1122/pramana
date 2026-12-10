import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.StateOfMizoramAct1986
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(5)"]),
    ("12", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("13", [""]),
    ("14", ["(1)"]),
    ("15", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("16", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(3)"]),
    ("22", [""]),
    ("23", ["(1)", "(2)"]),
    ("24", ["", "(a)"]),
    ("25", [""]),
    ("26", [""]),
    ("26A", [""]),
    ("27", ["(1)", "(2)"]),
    ("28", ["(1)", "(2)", "(2)(a)"]),
    ("29", [""]),
    ("30", [""]),
    ("31", ["(1)", "(2)", "(2)(a)", "(3)", "(3)(a)", "(4)", "(4)(a)", "(4)(b)", "(4)(a)#2", "(4)(b)#2"]),
    ("32", [""]),
    ("33", ["(1)", "(2)"]),
    ("34", ["(1)", "(2)"]),
    ("35", [""]),
    ("36", ["", "(a)"]),
    ("37", [""]),
    ("38", [""]),
    ("39", [""]),
    ("40", [""]),
    ("41", [""]),
    ("42", [""]),
    ("43", ["(1)", "(2)"]),
    ("44", [""]),
    ("45", [""]),
    ("46", [""]),
    ("47", ["(1)", "(2)"]),
    ("48", ["(1)", "(2)"])]


/-- State of Mizoram Act, 1986: every section's subdivision paths. Source: India Code the-state-of-mizoram-act-1986. -/
def index : ActIndex := {
  id := "state-of-mizoram-act-1986", title := "State of Mizoram Act, 1986",
  sections := s1}

theorem section_count : index.sections.length = 49 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.StateOfMizoramAct1986
