import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DestructiveInsectsAndPestsAct1914
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", ["", "(a)", "(c)"]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", [""]),
    ("4A", [""]),
    ("4B", ["", "(a)"]),
    ("4C", [""]),
    ("4D", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)", "(3)"]),
    ("5A", [""]),
    ("6", [""])]


/-- Destructive Insects and Pests Act, 1914: every section's subdivision paths. Source: India Code the-destructive-insects-and-pests-act-1914. -/
def index : ActIndex := {
  id := "destructive-insects-and-pests-act-1914", title := "Destructive Insects and Pests Act, 1914",
  sections := s1}

theorem section_count : index.sections.length = 11 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DestructiveInsectsAndPestsAct1914
