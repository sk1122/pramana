import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RepealingAndAmendingActSecondAct2017
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""])]


/-- Repealing and Amending Act Second Act, 2017: every section's subdivision paths. Source: India Code the-repealing-and-amending-act-second-act-2017. -/
def index : ActIndex := {
  id := "repealing-and-amending-act-second-act-2017", title := "Repealing and Amending Act Second Act, 2017",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RepealingAndAmendingActSecondAct2017
