import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MarriedWomenSPropertyAct1874
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(b)"]),
    ("7", [""]),
    ("8", ["(i)"]),
    ("9", ["", "(a)"]),
    ("10", [""])]


/-- Married Women S Property Act, 1874: every section's subdivision paths. Source: India Code the-married-women-s-property-act-1874. -/
def index : ActIndex := {
  id := "married-women-s-property-act-1874", title := "Married Women S Property Act, 1874",
  sections := s1}

theorem section_count : index.sections.length = 10 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MarriedWomenSPropertyAct1874
