import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ContemptOfCourtsAct1971
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(c)(i)", "(d)"]),
    ("3", ["(1)", "(2)", "(3)", "(3)(i)", "(3)(ii)", "(3)(ii)(a)", "(3)(i)#2", "(3)(b)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["", "(a)"]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)"]),
    ("13", ["", "(a)", "(b)"]),
    ("14", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)", "(4)"]),
    ("15", ["(1)", "(1)(a)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)"]),
    ("16", ["(1)", "(2)"]),
    ("17", ["(1)", "(2)", "(2)(a)", "(3)", "(4)", "(5)"]),
    ("18", ["(1)", "(2)"]),
    ("19", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)", "(4)(a)", "(4)(b)"]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""])]


/-- Contempt of Courts Act, 1971: every section's subdivision paths. Source: India Code the-contempt-of-courts-act-1971. -/
def index : ActIndex := {
  id := "contempt-of-courts-act-1971", title := "Contempt of Courts Act, 1971",
  sections := s1}

theorem section_count : index.sections.length = 24 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ContemptOfCourtsAct1971
