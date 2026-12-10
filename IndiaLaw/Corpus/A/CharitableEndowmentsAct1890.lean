import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CharitableEndowmentsAct1890
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", [""]),
    ("3", ["(1)", "(2)"]),
    ("3A", [""]),
    ("4", ["(1)", "(2)", "(4)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("6", ["(1)", "(1)(a)", "(2)", "(1)#2", "(2)#2", "(3)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(3)"]),
    ("11", [""]),
    ("12", ["", "(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""])]


/-- Charitable Endowments Act, 1890: every section's subdivision paths. Source: India Code the-charitable-endowments-act-1890. -/
def index : ActIndex := {
  id := "charitable-endowments-act-1890", title := "Charitable Endowments Act, 1890",
  sections := s1}

theorem section_count : index.sections.length = 16 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["4"] := by decide +kernel

end IndiaLaw.Corpus.A.CharitableEndowmentsAct1890
