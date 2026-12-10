import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.TeaAct1953
open IndiaLaw.Corpus


/-- Tea Act, 1953: every section's subdivision paths. Source: India Code the-tea-act-1953. -/
def index : ActIndex := {
  id := "tea-act-1953", title := "Tea Act, 1953",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.TeaAct1953
