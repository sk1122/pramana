import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.HighCourtsSealsAct1950
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["(1)", "(2)", "(3)"])]


/-- High Courts Seals Act, 1950: every section's subdivision paths. Source: India Code the-high-courts-seals-act-1950. -/
def index : ActIndex := {
  id := "high-courts-seals-act-1950", title := "High Courts Seals Act, 1950",
  sections := s1}

theorem section_count : index.sections.length = 2 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.HighCourtsSealsAct1950
