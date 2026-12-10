import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.FaridabadDevelopmentCorporationAct1956
open IndiaLaw.Corpus


/-- Faridabad Development Corporation Act, 1956: every section's subdivision paths. Source: India Code the-faridabad-development-corporation-act-1956. -/
def index : ActIndex := {
  id := "faridabad-development-corporation-act-1956", title := "Faridabad Development Corporation Act, 1956",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.FaridabadDevelopmentCorporationAct1956
