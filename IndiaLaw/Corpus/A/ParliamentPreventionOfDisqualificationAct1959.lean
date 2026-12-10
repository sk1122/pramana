import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ParliamentPreventionOfDisqualificationAct1959
open IndiaLaw.Corpus


/-- Parliament Prevention of Disqualification Act, 1959: every section's subdivision paths. Source: India Code the-parliament-prevention-of-disqualification-act-1959. -/
def index : ActIndex := {
  id := "parliament-prevention-of-disqualification-act-1959", title := "Parliament Prevention of Disqualification Act, 1959",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ParliamentPreventionOfDisqualificationAct1959
