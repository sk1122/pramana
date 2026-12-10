import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.OrissaWeightsAndMeasuresDelhiRepealAct1958
open IndiaLaw.Corpus


/-- Orissa Weights and Measures Delhi Repeal Act, 1958: every section's subdivision paths. Source: India Code the-orissa-weights-and-measures-delhi-repeal-act-1958. -/
def index : ActIndex := {
  id := "orissa-weights-and-measures-delhi-repeal-act-1958", title := "Orissa Weights and Measures Delhi Repeal Act, 1958",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.OrissaWeightsAndMeasuresDelhiRepealAct1958
