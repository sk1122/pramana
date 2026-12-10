import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.LegalTenderInscribedNotesAct1964
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["(1)", "(2)"])]


/-- Legal Tender Inscribed Notes Act, 1964: every section's subdivision paths. Source: India Code the-legal-tender-inscribed-notes-act-1964. -/
def index : ActIndex := {
  id := "legal-tender-inscribed-notes-act-1964", title := "Legal Tender Inscribed Notes Act, 1964",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.LegalTenderInscribedNotesAct1964
