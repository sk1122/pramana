import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MussalmanWakfRepealAct2025
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(2)"])]


/-- Mussalman Wakf Repeal Act, 2025: every section's subdivision paths. Source: India Code the-mussalman-wakf-repeal-act-2025. -/
def index : ActIndex := {
  id := "mussalman-wakf-repeal-act-2025", title := "Mussalman Wakf Repeal Act, 2025",
  sections := s1}

theorem section_count : index.sections.length = 2 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MussalmanWakfRepealAct2025
