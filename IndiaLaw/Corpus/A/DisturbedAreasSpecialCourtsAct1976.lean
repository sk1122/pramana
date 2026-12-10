import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DisturbedAreasSpecialCourtsAct1976
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("3", ["(1)", "(1)(i)", "(2)", "(2)(a)"]),
    ("4", ["(1)", "(2)", "(3)", "(3)(a)", "(4)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)", "(5)", "(6)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(1)", "(2)"]),
    ("10", ["(1)", "(2)"])]


/-- Disturbed Areas Special Courts Act, 1976: every section's subdivision paths. Source: India Code the-disturbed-areas-special-courts-act-1976. -/
def index : ActIndex := {
  id := "disturbed-areas-special-courts-act-1976", title := "Disturbed Areas Special Courts Act, 1976",
  sections := s1}

theorem section_count : index.sections.length = 10 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DisturbedAreasSpecialCourtsAct1976
