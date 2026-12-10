import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SugarDevelopmentFundAct1982
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", ["(1)", "(1)(a)", "(1)(aa)", "(1)(aaa)", "(1)(b)", "(1)(bb)", "(1)(bbb)", "(1)(bbbb)", "(1)(c)", "(2)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)"])]


/-- Sugar Development Fund Act, 1982: every section's subdivision paths. Source: India Code the-sugar-development-fund-act-1982. -/
def index : ActIndex := {
  id := "sugar-development-fund-act-1982", title := "Sugar Development Fund Act, 1982",
  sections := s1}

theorem section_count : index.sections.length = 9 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SugarDevelopmentFundAct1982
