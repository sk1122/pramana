import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MadrasBoardOfRevenue1849
open IndiaLaw.Corpus


/-- Madras Board of Revenue, 1849: every section's subdivision paths. Source: India Code madras-board-of-revenue-1849. -/
def index : ActIndex := {
  id := "madras-board-of-revenue-1849", title := "Madras Board of Revenue, 1849",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MadrasBoardOfRevenue1849
