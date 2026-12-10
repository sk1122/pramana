import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DestructionOfRecordsAct1917
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(b)(i)", "(2)(b)(ii)", "(3)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""])]


/-- Destruction of Records Act, 1917: every section's subdivision paths. Source: India Code the-destruction-of-records-act-1917. -/
def index : ActIndex := {
  id := "destruction-of-records-act-1917", title := "Destruction of Records Act, 1917",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DestructionOfRecordsAct1917
