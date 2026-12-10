import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.LegalPractitionersAct1879
open IndiaLaw.Corpus


/-- Legal Practitioners Act, 1879: every section's subdivision paths. Source: India Code the-legal-practitioners-act-1879. -/
def index : ActIndex := {
  id := "legal-practitioners-act-1879", title := "Legal Practitioners Act, 1879",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.LegalPractitionersAct1879
