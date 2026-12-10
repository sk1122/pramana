import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.OrphanagesAndOtherCharitableHomesSupervisionAndControlAct1960
open IndiaLaw.Corpus


/-- Orphanages and Other Charitable Homes Supervision and Control Act, 1960: every section's subdivision paths. Source: India Code the-orphanages-and-other-charitable-homes-supervision-and-control-act-1960. -/
def index : ActIndex := {
  id := "orphanages-and-other-charitable-homes-supervision-and-control-act-1960", title := "Orphanages and Other Charitable Homes Supervision and Control Act, 1960",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.OrphanagesAndOtherCharitableHomesSupervisionAndControlAct1960
