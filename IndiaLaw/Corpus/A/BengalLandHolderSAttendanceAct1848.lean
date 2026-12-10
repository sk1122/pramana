import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BengalLandHolderSAttendanceAct1848
open IndiaLaw.Corpus


/-- Bengal Land Holder S Attendance Act, 1848: every section's subdivision paths. Source: India Code the-bengal-land-holder-s-attendance-act-1848. -/
def index : ActIndex := {
  id := "bengal-land-holder-s-attendance-act-1848", title := "Bengal Land Holder S Attendance Act, 1848",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BengalLandHolderSAttendanceAct1848
