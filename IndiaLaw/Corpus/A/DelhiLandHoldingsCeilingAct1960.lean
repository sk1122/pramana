import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DelhiLandHoldingsCeilingAct1960
open IndiaLaw.Corpus


/-- Delhi Land Holdings Ceiling Act, 1960: every section's subdivision paths. Source: India Code the-delhi-land-holdings-ceiling-act-1960. -/
def index : ActIndex := {
  id := "delhi-land-holdings-ceiling-act-1960", title := "Delhi Land Holdings Ceiling Act, 1960",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DelhiLandHoldingsCeilingAct1960
