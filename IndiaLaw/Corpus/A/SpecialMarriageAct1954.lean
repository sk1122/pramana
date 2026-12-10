import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SpecialMarriageAct1954
open IndiaLaw.Corpus


/-- Special Marriage Act, 1954: every section's subdivision paths. Source: India Code the-special-marriage-act-1954. -/
def index : ActIndex := {
  id := "special-marriage-act-1954", title := "Special Marriage Act, 1954",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SpecialMarriageAct1954
