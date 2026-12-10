import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ExtendingCertainActsToStraitsSettlement1852
open IndiaLaw.Corpus


/-- Extending Certain Acts to Straits Settlement, 1852: every section's subdivision paths. Source: India Code extending-certain-acts-to-straits-settlement-1852. -/
def index : ActIndex := {
  id := "extending-certain-acts-to-straits-settlement-1852", title := "Extending Certain Acts to Straits Settlement, 1852",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ExtendingCertainActsToStraitsSettlement1852
