import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PreventionOfCrueltyToAnimalsAct1960
open IndiaLaw.Corpus


/-- Prevention of Cruelty to Animals Act, 1960: every section's subdivision paths. Source: India Code the-prevention-of-cruelty-to-animals-act-1960. -/
def index : ActIndex := {
  id := "prevention-of-cruelty-to-animals-act-1960", title := "Prevention of Cruelty to Animals Act, 1960",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PreventionOfCrueltyToAnimalsAct1960
