import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PoliceAgraAct1854
open IndiaLaw.Corpus


/-- Police Agra Act, 1854: every section's subdivision paths. Source: India Code the-police-agra-act-1854. -/
def index : ActIndex := {
  id := "police-agra-act-1854", title := "Police Agra Act, 1854",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PoliceAgraAct1854
