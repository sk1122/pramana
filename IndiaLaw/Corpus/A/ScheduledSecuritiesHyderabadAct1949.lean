import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ScheduledSecuritiesHyderabadAct1949
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(i)", "(ii)", "(iii)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(2)"])]


/-- Scheduled Securities Hyderabad Act, 1949: every section's subdivision paths. Source: India Code the-scheduled-securities-hyderabad-act-1949. -/
def index : ActIndex := {
  id := "scheduled-securities-hyderabad-act-1949", title := "Scheduled Securities Hyderabad Act, 1949",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ScheduledSecuritiesHyderabadAct1949
