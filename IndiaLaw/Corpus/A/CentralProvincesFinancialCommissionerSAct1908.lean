import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CentralProvincesFinancialCommissionerSAct1908
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", ["(1)", "(2)"]),
    ("3", [""]),
    ("4", ["", "(1)", "(2)", "(3)", "(4)"]),
    ("5", [""]),
    ("6", [""])]


/-- Central Provinces Financial Commissioner S Act, 1908: every section's subdivision paths. Source: India Code the-central-provinces-financial-commissioner-s-act-1908. -/
def index : ActIndex := {
  id := "central-provinces-financial-commissioner-s-act-1908", title := "Central Provinces Financial Commissioner S Act, 1908",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CentralProvincesFinancialCommissionerSAct1908
