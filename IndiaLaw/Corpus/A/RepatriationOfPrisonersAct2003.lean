import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RepatriationOfPrisonersAct2003
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("6", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"]),
    ("7", ["(1)", "(1)(a)", "(2)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(5)", "(6)"]),
    ("14", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("15", [""]),
    ("16", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(2)(v)", "(2)(vi)", "(2)(vii)", "(2)(vii)(a)", "(2)(vii)(b)", "(2)(vii)(c)"])]


/-- Repatriation of Prisoners Act, 2003: every section's subdivision paths. Source: India Code the-repatriation-of-prisoners-act-2003. -/
def index : ActIndex := {
  id := "repatriation-of-prisoners-act-2003", title := "Repatriation of Prisoners Act, 2003",
  sections := s1}

theorem section_count : index.sections.length = 16 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RepatriationOfPrisonersAct2003
