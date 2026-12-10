import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndianStatisticalInstituteAct1959
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(3)", "(4)"]),
    ("7", ["", "(a)"]),
    ("8", ["(1)", "(1)(a)", "(2)"]),
    ("9", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)", "(4)"]),
    ("10", [""]),
    ("11", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("12", ["(1)", "(1)(i)", "(2)", "(3)", "(3)(a)", "(3)(a)(i)", "(3)(a)(ii)", "(3)(b)"])]


/-- Indian Statistical Institute Act, 1959: every section's subdivision paths. Source: India Code the-indian-statistical-institute-act-1959. -/
def index : ActIndex := {
  id := "indian-statistical-institute-act-1959", title := "Indian Statistical Institute Act, 1959",
  sections := s1}

theorem section_count : index.sections.length = 12 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.IndianStatisticalInstituteAct1959
