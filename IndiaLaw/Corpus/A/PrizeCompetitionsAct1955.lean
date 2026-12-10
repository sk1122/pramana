import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PrizeCompetitionsAct1955
open IndiaLaw.Corpus


/-- Prize Competitions Act, 1955: every section's subdivision paths. Source: India Code the-prize-competitions-act-1955. -/
def index : ActIndex := {
  id := "prize-competitions-act-1955", title := "Prize Competitions Act, 1955",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PrizeCompetitionsAct1955
