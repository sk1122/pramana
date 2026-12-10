import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BillsOfLadingAct2025
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)"]),
    ("3", ["", "(a)"]),
    ("4", ["(1)", "(2)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(2)(a)", "(2)(f)", "(3)", "(3)(a)"])]


/-- Bills of Lading Act, 2025: every section's subdivision paths. Source: India Code the-bills-of-lading-act-2025. -/
def index : ActIndex := {
  id := "bills-of-lading-act-2025", title := "Bills of Lading Act, 2025",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BillsOfLadingAct2025
