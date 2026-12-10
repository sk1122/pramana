import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.TyreCorporationOfIndiaLimitedDisinvestmentOfOwnershipAct2007
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", ["(1)", "(2)"]),
    ("4", ["", "(a)", "(b)"]),
    ("5", ["(1)", "(2)"]),
    ("6", [""])]


/-- Tyre Corporation of India Limited Disinvestment of Ownership Act, 2007: every section's subdivision paths. Source: India Code the-tyre-corporation-of-india-limited-disinvestment-of-ownership-act-2007. -/
def index : ActIndex := {
  id := "tyre-corporation-of-india-limited-disinvestment-of-ownership-act-2007", title := "Tyre Corporation of India Limited Disinvestment of Ownership Act, 2007",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.TyreCorporationOfIndiaLimitedDisinvestmentOfOwnershipAct2007
