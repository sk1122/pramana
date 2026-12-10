import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.LandImprovementLoansAct1883
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(2)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)", "(1)#2", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)#2", "(3)", "(3)(a)", "(3)(b)"]),
    ("10", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("11", [""]),
    ("12", [""])]


/-- Land Improvement Loans Act, 1883: every section's subdivision paths. Source: India Code the-land-improvement-loans-act-1883. -/
def index : ActIndex := {
  id := "land-improvement-loans-act-1883", title := "Land Improvement Loans Act, 1883",
  sections := s1}

theorem section_count : index.sections.length = 12 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.LandImprovementLoansAct1883
