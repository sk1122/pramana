import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MurshidabadAct1891
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", [""]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""])]


/-- Murshidabad Act, 1891: every section's subdivision paths. Source: India Code the-murshidabad-act-1891. -/
def index : ActIndex := {
  id := "murshidabad-act-1891", title := "Murshidabad Act, 1891",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MurshidabadAct1891
