import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SuitsValuationAct1887
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", ["(1)", "(2)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("11", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)"]),
    ("12", ["", "(a)"])]


/-- Suits Valuation Act, 1887: every section's subdivision paths. Source: India Code the-suits-valuation-act-1887. -/
def index : ActIndex := {
  id := "suits-valuation-act-1887", title := "Suits Valuation Act, 1887",
  sections := s1}

theorem section_count : index.sections.length = 11 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SuitsValuationAct1887
