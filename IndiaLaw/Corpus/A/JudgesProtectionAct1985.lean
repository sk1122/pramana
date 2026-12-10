import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.JudgesProtectionAct1985
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)"]),
    ("3", ["(1)", "(2)"]),
    ("4", [""])]


/-- Judges Protection Act, 1985: every section's subdivision paths. Source: India Code the-judges-protection-act-1985. -/
def index : ActIndex := {
  id := "judges-protection-act-1985", title := "Judges Protection Act, 1985",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.JudgesProtectionAct1985
