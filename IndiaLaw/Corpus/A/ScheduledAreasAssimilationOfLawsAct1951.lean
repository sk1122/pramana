import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ScheduledAreasAssimilationOfLawsAct1951
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""])]


/-- Scheduled Areas Assimilation of Laws Act, 1951: every section's subdivision paths. Source: India Code the-scheduled-areas-assimilation-of-laws-act-1951. -/
def index : ActIndex := {
  id := "scheduled-areas-assimilation-of-laws-act-1951", title := "Scheduled Areas Assimilation of Laws Act, 1951",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ScheduledAreasAssimilationOfLawsAct1951
