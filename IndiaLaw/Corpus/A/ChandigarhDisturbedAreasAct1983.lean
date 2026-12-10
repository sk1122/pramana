import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ChandigarhDisturbedAreasAct1983
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(2)"])]


/-- Chandigarh Disturbed Areas Act, 1983: every section's subdivision paths. Source: India Code the-chandigarh-disturbed-areas-act-1983. -/
def index : ActIndex := {
  id := "chandigarh-disturbed-areas-act-1983", title := "Chandigarh Disturbed Areas Act, 1983",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ChandigarhDisturbedAreasAct1983
