import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MadrasCityCivilCourtAct1892
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", ["", "(1)", "(2)", "(3)"]),
    ("3", ["", "(a)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)"]),
    ("6", ["", "(a)"]),
    ("7", ["(1)", "(2)", "(3)", "(3)(a)", "(4)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(2)"]),
    ("16", [""]),
    ("17", [""]),
    ("18", ["(1)", "(2)"])]


/-- Madras City Civil Court Act, 1892: every section's subdivision paths. Source: India Code the-madras-city-civil-court-act-1892. -/
def index : ActIndex := {
  id := "madras-city-civil-court-act-1892", title := "Madras City Civil Court Act, 1892",
  sections := s1}

theorem section_count : index.sections.length = 18 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MadrasCityCivilCourtAct1892
