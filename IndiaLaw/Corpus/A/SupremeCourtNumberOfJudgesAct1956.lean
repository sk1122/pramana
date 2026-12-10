import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SupremeCourtNumberOfJudgesAct1956
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""])]


/-- Supreme Court Number of Judges Act, 1956: every section's subdivision paths. Source: India Code the-supreme-court-number-of-judges-act-1956. -/
def index : ActIndex := {
  id := "supreme-court-number-of-judges-act-1956", title := "Supreme Court Number of Judges Act, 1956",
  sections := s1}

theorem section_count : index.sections.length = 2 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SupremeCourtNumberOfJudgesAct1956
