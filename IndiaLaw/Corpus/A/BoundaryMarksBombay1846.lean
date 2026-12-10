import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BoundaryMarksBombay1846
open IndiaLaw.Corpus


/-- Boundary Marks Bombay, 1846: every section's subdivision paths. Source: India Code the-boundary-marks-bombay-1846. -/
def index : ActIndex := {
  id := "boundary-marks-bombay-1846", title := "Boundary Marks Bombay, 1846",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BoundaryMarksBombay1846
