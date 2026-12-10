import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MajorityAct1875
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)"]),
    ("3", ["(1)", "(2)"])]


/-- Majority Act, 1875: every section's subdivision paths. Source: India Code the-majority-act-1875. -/
def index : ActIndex := {
  id := "majority-act-1875", title := "Majority Act, 1875",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MajorityAct1875
