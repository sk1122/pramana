import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ArmedForcesSpecialPowersAct1958
open IndiaLaw.Corpus


/-- Armed Forces Special Powers Act, 1958: every section's subdivision paths. Source: India Code the-armed-forces-special-powers-act-1958. -/
def index : ActIndex := {
  id := "armed-forces-special-powers-act-1958", title := "Armed Forces Special Powers Act, 1958",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ArmedForcesSpecialPowersAct1958
