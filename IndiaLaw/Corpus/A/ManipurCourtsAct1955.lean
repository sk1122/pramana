import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ManipurCourtsAct1955
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(i)", "(ii)", "(iii)", "(iv)", "(v)", "(vi)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(1)", "(2)"]),
    ("10", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)"]),
    ("11", ["(1)", "(2)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["", "(i)", "(ii)", "(iii)"]),
    ("17", ["(1)", "(2)"]),
    ("18", ["(1)", "(2)"]),
    ("19", ["(1)", "(2)"]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", ["(1)", "(2)"]),
    ("24", [""]),
    ("25", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("26", ["(1)", "(2)", "(3)"]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", ["(1)", "(2)", "(3)", "(4)"]),
    ("31", [""]),
    ("32", ["", "(a)"]),
    ("33", [""]),
    ("34", ["", "(i)", "(ii)"]),
    ("35", ["(1)", "(2)"]),
    ("36", [""]),
    ("37", [""]),
    ("38", [""]),
    ("39", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)"]),
    ("40", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)"]),
    ("41", ["(1)", "(2)", "(3)", "(4)"]),
    ("42", ["(1)", "(2)"]),
    ("43", ["(1)", "(2)", "(3)"]),
    ("44", ["(1)", "(2)", "(3)"]),
    ("45", ["(1)", "(2)"]),
    ("46", [""])]


/-- Manipur Courts Act, 1955: every section's subdivision paths. Source: India Code the-manipur-courts-act-1955. -/
def index : ActIndex := {
  id := "manipur-courts-act-1955", title := "Manipur Courts Act, 1955",
  sections := s1}

theorem section_count : index.sections.length = 46 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ManipurCourtsAct1955
