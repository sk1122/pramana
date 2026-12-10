import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BengalEmbankmentAct1855
open IndiaLaw.Corpus


/-- Bengal Embankment Act, 1855: every section's subdivision paths. Source: India Code the-bengal-embankment-act-1855. -/
def index : ActIndex := {
  id := "bengal-embankment-act-1855", title := "Bengal Embankment Act, 1855",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BengalEmbankmentAct1855
