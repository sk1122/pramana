import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MadrasCityLandRevenueAct1851
open IndiaLaw.Corpus


/-- Madras City Land Revenue Act, 1851: every section's subdivision paths. Source: India Code the-madras-city-land-revenue-act-1851. -/
def index : ActIndex := {
  id := "madras-city-land-revenue-act-1851", title := "Madras City Land Revenue Act, 1851",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MadrasCityLandRevenueAct1851
