import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ImprovementsInTownsAct1850
open IndiaLaw.Corpus


/-- Improvements in Towns Act, 1850: every section's subdivision paths. Source: India Code the-improvements-in-towns-act-1850. -/
def index : ActIndex := {
  id := "improvements-in-towns-act-1850", title := "Improvements in Towns Act, 1850",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ImprovementsInTownsAct1850
