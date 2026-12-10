import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RevenueRecoveryAct1890
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", ["", "(1)", "(2)"]),
    ("3", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("4", ["(1)", "(2)", "(3)", "(3)(b)"]),
    ("5", ["", "(1)", "(2)", "(3)", "(4)", "(1)#2", "(2)#2", "(3)#2", "(4)#2"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(b)", "(5)(c)"]),
    ("7", ["", "(a)"]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", ["", "(1)"])]


/-- Revenue Recovery Act, 1890: every section's subdivision paths. Source: India Code the-revenue-recovery-act-1890. -/
def index : ActIndex := {
  id := "revenue-recovery-act-1890", title := "Revenue Recovery Act, 1890",
  sections := s1}

theorem section_count : index.sections.length = 10 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RevenueRecoveryAct1890
