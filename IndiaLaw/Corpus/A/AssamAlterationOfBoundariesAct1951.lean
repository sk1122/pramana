import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AssamAlterationOfBoundariesAct1951
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""])]


/-- Assam Alteration of Boundaries Act, 1951: every section's subdivision paths. Source: India Code the-assam-alteration-of-boundaries-act-1951. -/
def index : ActIndex := {
  id := "assam-alteration-of-boundaries-act-1951", title := "Assam Alteration of Boundaries Act, 1951",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AssamAlterationOfBoundariesAct1951
