import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BengalGhatwaliLandAct1859
open IndiaLaw.Corpus


/-- Bengal Ghatwali Land Act, 1859: every section's subdivision paths. Source: India Code the-bengal-ghatwali-land-act-1859. -/
def index : ActIndex := {
  id := "bengal-ghatwali-land-act-1859", title := "Bengal Ghatwali Land Act, 1859",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BengalGhatwaliLandAct1859
