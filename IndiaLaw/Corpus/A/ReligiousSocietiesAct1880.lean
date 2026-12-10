import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ReligiousSocietiesAct1880
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""])]


/-- Religious Societies Act, 1880: every section's subdivision paths. Source: India Code the-religious-societies-act-1880. -/
def index : ActIndex := {
  id := "religious-societies-act-1880", title := "Religious Societies Act, 1880",
  sections := s1}

theorem section_count : index.sections.length = 9 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ReligiousSocietiesAct1880
