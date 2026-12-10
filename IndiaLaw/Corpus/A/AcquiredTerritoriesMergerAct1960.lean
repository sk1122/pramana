import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AcquiredTerritoriesMergerAct1960
open IndiaLaw.Corpus


/-- Acquired Territories Merger Act, 1960: every section's subdivision paths. Source: India Code the-acquired-territories-merger-act-1960. -/
def index : ActIndex := {
  id := "acquired-territories-merger-act-1960", title := "Acquired Territories Merger Act, 1960",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AcquiredTerritoriesMergerAct1960
