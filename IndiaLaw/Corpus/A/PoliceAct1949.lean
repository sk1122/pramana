import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PoliceAct1949
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(2)"]),
    ("6", [""]),
    ("7", [""])]


/-- Police Act, 1949: every section's subdivision paths. Source: India Code the-police-act-1949. -/
def index : ActIndex := {
  id := "police-act-1949", title := "Police Act, 1949",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PoliceAct1949
