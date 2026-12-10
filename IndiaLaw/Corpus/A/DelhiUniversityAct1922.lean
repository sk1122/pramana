import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DelhiUniversityAct1922
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(d)", "(f)", "(g)", "(h)", "(i)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["", "(a)"]),
    ("5", ["(1)", "(1A)", "(2)"]),
    ("6", [""]),
    ("7", ["(1)", "(3)", "(4)"]),
    ("7A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("7B", ["(1)", "(2)"]),
    ("8", ["", "(i)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["", "(i)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(hh)", "(hhh)", "(hhh)(i)"]),
    ("29", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(2)(v)", "(2)(vi)", "(2)(vii)", "(2)(viii)", "(3)"]),
    ("30", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)"]),
    ("31", ["(1)", "(1)(i)", "(1)(ii)", "(1)(ii)(a)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("32", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)", "(5)"]),
    ("33", [""]),
    ("34", ["(1)", "(2)"]),
    ("35", ["(1)", "(2)", "(3)", "(4)"]),
    ("37", [""]),
    ("38", ["(1)", "(2)"]),
    ("39", ["(1)", "(2)", "(3)"]),
    ("40", [""]),
    ("41", [""]),
    ("42", [""]),
    ("43", [""]),
    ("44", [""]),
    ("45", ["(1)", "(2)"]),
    ("46", ["(1)", "(2)"]),
    ("47", [""]),
    ("48", [""])]


/-- Delhi University Act, 1922: every section's subdivision paths. Source: India Code the-delhi-university-act-1922. -/
def index : ActIndex := {
  id := "delhi-university-act-1922", title := "Delhi University Act, 1922",
  sections := s1}

theorem section_count : index.sections.length = 49 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["7"] := by decide +kernel

end IndiaLaw.Corpus.A.DelhiUniversityAct1922
