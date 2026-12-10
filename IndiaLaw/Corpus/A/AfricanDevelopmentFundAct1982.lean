import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AfricanDevelopmentFundAct1982
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("4", [""]),
    ("5", ["(1)", "(1)(a)", "(2)"]),
    ("6", [""]),
    ("7", ["", "(i)", "(ii)", "(i)#2", "(ii)#2"])]


/-- African Development Fund Act, 1982: every section's subdivision paths. Source: India Code the-african-development-fund-act-1982. -/
def index : ActIndex := {
  id := "african-development-fund-act-1982", title := "African Development Fund Act, 1982",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AfricanDevelopmentFundAct1982
