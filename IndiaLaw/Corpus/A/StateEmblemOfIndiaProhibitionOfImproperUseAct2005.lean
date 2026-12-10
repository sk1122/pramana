import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.StateEmblemOfIndiaProhibitionOfImproperUseAct2005
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(1)(a)", "(2)"]),
    ("6", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)"]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)", "(3)(ii)"])]


/-- State Emblem of India Prohibition of Improper Use Act, 2005: every section's subdivision paths. Source: India Code the-state-emblem-of-india-prohibition-of-improper-use-act-2005. -/
def index : ActIndex := {
  id := "state-emblem-of-india-prohibition-of-improper-use-act-2005", title := "State Emblem of India Prohibition of Improper Use Act, 2005",
  sections := s1}

theorem section_count : index.sections.length = 11 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.StateEmblemOfIndiaProhibitionOfImproperUseAct2005
