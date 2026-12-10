import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.KazisAct1880
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["", "(a)"])]


/-- Kazis Act, 1880: every section's subdivision paths. Source: India Code the-kazis-act-1880. -/
def index : ActIndex := {
  id := "kazis-act-1880", title := "Kazis Act, 1880",
  sections := s1}

theorem section_count : index.sections.length = 5 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.KazisAct1880
