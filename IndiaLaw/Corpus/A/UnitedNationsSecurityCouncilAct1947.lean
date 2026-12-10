import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.UnitedNationsSecurityCouncilAct1947
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""])]


/-- United Nations Security Council Act, 1947: every section's subdivision paths. Source: India Code the-united-nations-security-council-act-1947. -/
def index : ActIndex := {
  id := "united-nations-security-council-act-1947", title := "United Nations Security Council Act, 1947",
  sections := s1}

theorem section_count : index.sections.length = 2 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.UnitedNationsSecurityCouncilAct1947
