import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.InterestAct1978
open IndiaLaw.Corpus


/-- Interest Act, 1978: every section's subdivision paths. Source: India Code the-interest-act-1978. -/
def index : ActIndex := {
  id := "interest-act-1978", title := "Interest Act, 1978",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.InterestAct1978
