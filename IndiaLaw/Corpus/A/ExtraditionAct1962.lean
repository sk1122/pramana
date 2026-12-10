import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ExtraditionAct1962
open IndiaLaw.Corpus


/-- Extradition Act, 1962: every section's subdivision paths. Source: India Code the-extradition-act-1962. -/
def index : ActIndex := {
  id := "extradition-act-1962", title := "Extradition Act, 1962",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ExtraditionAct1962
