import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.OathsAct1969
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(2)(a)"]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(1)", "(2)"])]


/-- Oaths Act, 1969: every section's subdivision paths. Source: India Code the-oaths-act-1969. -/
def index : ActIndex := {
  id := "oaths-act-1969", title := "Oaths Act, 1969",
  sections := s1}

theorem section_count : index.sections.length = 9 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.OathsAct1969
