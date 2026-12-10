import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CalcuttaHighCourtJurisdictionalLimitsAct1919
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""])]


/-- Calcutta High Court Jurisdictional Limits Act, 1919: every section's subdivision paths. Source: India Code the-calcutta-high-court-jurisdictional-limits-act-1919. -/
def index : ActIndex := {
  id := "calcutta-high-court-jurisdictional-limits-act-1919", title := "Calcutta High Court Jurisdictional Limits Act, 1919",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CalcuttaHighCourtJurisdictionalLimitsAct1919
