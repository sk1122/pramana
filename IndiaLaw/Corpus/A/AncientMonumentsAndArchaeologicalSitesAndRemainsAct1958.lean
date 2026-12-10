import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AncientMonumentsAndArchaeologicalSitesAndRemainsAct1958
open IndiaLaw.Corpus


/-- Ancient Monuments and Archaeological Sites and Remains Act, 1958: every section's subdivision paths. Source: India Code the-ancient-monuments-and-archaeological-sites-and-remains-act-1958. -/
def index : ActIndex := {
  id := "ancient-monuments-and-archaeological-sites-and-remains-act-1958", title := "Ancient Monuments and Archaeological Sites and Remains Act, 1958",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AncientMonumentsAndArchaeologicalSitesAndRemainsAct1958
