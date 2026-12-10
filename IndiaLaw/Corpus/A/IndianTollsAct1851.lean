import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndianTollsAct1851
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("1A", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""])]


/-- Indian Tolls Act, 1851: every section's subdivision paths. Source: India Code the-indian-tolls-act-1851. -/
def index : ActIndex := {
  id := "indian-tolls-act-1851", title := "Indian Tolls Act, 1851",
  sections := s1}

theorem section_count : index.sections.length = 9 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.IndianTollsAct1851
