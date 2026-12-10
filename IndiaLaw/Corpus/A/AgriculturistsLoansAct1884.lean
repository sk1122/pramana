import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AgriculturistsLoansAct1884
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(2)", "(3)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)"]),
    ("5", ["", "(3)"]),
    ("6", [""]),
    ("7", [""])]


/-- Agriculturists Loans Act, 1884: every section's subdivision paths. Source: India Code the-agriculturists-loans-act-1884. -/
def index : ActIndex := {
  id := "agriculturists-loans-act-1884", title := "Agriculturists Loans Act, 1884",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["5"] := by decide +kernel

end IndiaLaw.Corpus.A.AgriculturistsLoansAct1884
