import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.WasteLandsClaimsAct1863
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("2", ["/proviso"])]


/-- Waste Lands Claims Act, 1863: every section's subdivision paths. Source: India Code the-waste-lands-claims-act-1863. -/
def index : ActIndex := {
  id := "waste-lands-claims-act-1863", title := "Waste Lands Claims Act, 1863",
  sections := s1}

theorem section_count : index.sections.length = 1 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.WasteLandsClaimsAct1863
