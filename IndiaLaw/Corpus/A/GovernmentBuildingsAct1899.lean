import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.GovernmentBuildingsAct1899
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", [""]),
    ("4", ["(1)", "(2)"])]


/-- Government Buildings Act, 1899: every section's subdivision paths. Source: India Code the-government-buildings-act-1899. -/
def index : ActIndex := {
  id := "government-buildings-act-1899", title := "Government Buildings Act, 1899",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.GovernmentBuildingsAct1899
