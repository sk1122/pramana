import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.KhaddarProtectionOfNameAct1950
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""])]


/-- Khaddar Protection of Name Act, 1950: every section's subdivision paths. Source: India Code the-khaddar-protection-of-name-act-1950. -/
def index : ActIndex := {
  id := "khaddar-protection-of-name-act-1950", title := "Khaddar Protection of Name Act, 1950",
  sections := s1}

theorem section_count : index.sections.length = 2 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.KhaddarProtectionOfNameAct1950
