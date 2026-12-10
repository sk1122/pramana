import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BengalMilitaryPoliceAct1892
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(1)(i)", "(2)", "(2)(a)"]),
    ("5", ["", "(a)", "(e)"]),
    ("6", ["", "(a)", "(l)"]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("8", [""]),
    ("9", ["(1)", "(2)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""])]


/-- Bengal Military Police Act, 1892: every section's subdivision paths. Source: India Code the-bengal-military-police-act-1892. -/
def index : ActIndex := {
  id := "bengal-military-police-act-1892", title := "Bengal Military Police Act, 1892",
  sections := s1}

theorem section_count : index.sections.length = 13 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BengalMilitaryPoliceAct1892
