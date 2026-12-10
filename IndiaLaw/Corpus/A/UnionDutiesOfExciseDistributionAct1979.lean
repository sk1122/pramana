import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.UnionDutiesOfExciseDistributionAct1979
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)"]),
    ("6", ["", "(i)"])]


/-- Union Duties of Excise Distribution Act, 1979: every section's subdivision paths. Source: India Code the-union-duties-of-excise-distribution-act-1979. -/
def index : ActIndex := {
  id := "union-duties-of-excise-distribution-act-1979", title := "Union Duties of Excise Distribution Act, 1979",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.UnionDutiesOfExciseDistributionAct1979
