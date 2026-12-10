import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RepealingAndAmendingSecondAct2015
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", ["", "(i)", "(ii)"])]


/-- Repealing and Amending Second Act, 2015: every section's subdivision paths. Source: India Code the-repealing-and-amending-second-act-2015. -/
def index : ActIndex := {
  id := "repealing-and-amending-second-act-2015", title := "Repealing and Amending Second Act, 2015",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RepealingAndAmendingSecondAct2015
