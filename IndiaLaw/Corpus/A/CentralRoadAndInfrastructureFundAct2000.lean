import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CentralRoadAndInfrastructureFundAct2000
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(f)"]),
    ("3", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)"]),
    ("7", ["(1)", "(1)(i)", "(1)(ii)", "(1)(iii)", "(1)(iv)", "(2)", "(3)"]),
    ("7A", [""]),
    ("8", ["(1)", "(2)"]),
    ("9", ["", "(a)", "(b)"]),
    ("10", ["(1)", "(1)(i)", "(1)(ii)", "(1)(iv)", "(1)(iv)(vi)", "(2)"]),
    ("11", ["(1)", "(2)", "(3)", "(3)(a)", "(4)", "(5)"]),
    ("12", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(d)"]),
    ("13", [""]),
    ("14", ["", "(a)", "(b)"]),
    ("15", ["(1)", "(2)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(a)", "(2)(b)#2", "(2)(c)#2", "(2)(d)#2", "(2)(e)#2", "(2)(f)#2"])]


/-- Central Road and Infrastructure Fund Act, 2000: every section's subdivision paths. Source: India Code the-central-road-and-infrastructure-fund-act-2000. -/
def index : ActIndex := {
  id := "central-road-and-infrastructure-fund-act-2000", title := "Central Road and Infrastructure Fund Act, 2000",
  sections := s1}

theorem section_count : index.sections.length = 16 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CentralRoadAndInfrastructureFundAct2000
