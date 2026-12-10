import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RepealingAndAmendingAct2025
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", ["", "(ii)", "(a)", "(b)", "(b)(ii)", "(b)(iii)", "(b)#2"])]


/-- Repealing and Amending Act, 2025: every section's subdivision paths. Source: India Code the-repealing-and-amending-act-2025. -/
def index : ActIndex := {
  id := "repealing-and-amending-act-2025", title := "Repealing and Amending Act, 2025",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RepealingAndAmendingAct2025
