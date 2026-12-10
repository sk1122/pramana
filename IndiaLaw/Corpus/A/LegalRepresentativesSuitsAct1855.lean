import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.LegalRepresentativesSuitsAct1855
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""])]


/-- Legal Representatives Suits Act, 1855: every section's subdivision paths. Source: India Code the-legal-representatives-suits-act-1855. -/
def index : ActIndex := {
  id := "legal-representatives-suits-act-1855", title := "Legal Representatives Suits Act, 1855",
  sections := s1}

theorem section_count : index.sections.length = 1 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.LegalRepresentativesSuitsAct1855
