import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NorthEasternCouncilAct1971
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", ["(1)", "(1)(i)", "(1)(ii)", "(1)(iii)", "(2)", "(3)", "(4)"]),
    ("4", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(b)(i)", "(3)(d)", "(4)", "(5)"]),
    ("5", ["(1)", "(2)", "(3)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(3)", "(4)"]),
    ("8", [""])]


/-- North Eastern Council Act, 1971: every section's subdivision paths. Source: India Code the-north-eastern-council-act-1971. -/
def index : ActIndex := {
  id := "north-eastern-council-act-1971", title := "North Eastern Council Act, 1971",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NorthEasternCouncilAct1971
