import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ContingencyFundOfIndiaAct1950
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["(1)", "(2)", "(3)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)"])]


/-- Contingency Fund of India Act, 1950: every section's subdivision paths. Source: India Code the-contingency-fund-of-india-act-1950. -/
def index : ActIndex := {
  id := "contingency-fund-of-india-act-1950", title := "Contingency Fund of India Act, 1950",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ContingencyFundOfIndiaAct1950
