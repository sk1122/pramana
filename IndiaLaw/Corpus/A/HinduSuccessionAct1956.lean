import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.HinduSuccessionAct1956
open IndiaLaw.Corpus


/-- Hindu Succession Act, 1956: every section's subdivision paths. Source: India Code the-hindu-succession-act-1956. -/
def index : ActIndex := {
  id := "hindu-succession-act-1956", title := "Hindu Succession Act, 1956",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.HinduSuccessionAct1956
