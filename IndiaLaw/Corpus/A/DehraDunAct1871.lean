import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DehraDunAct1871
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""])]


/-- Dehra Dun Act, 1871: every section's subdivision paths. Source: India Code the-dehra-dun-act-1871. -/
def index : ActIndex := {
  id := "dehra-dun-act-1871", title := "Dehra Dun Act, 1871",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DehraDunAct1871
