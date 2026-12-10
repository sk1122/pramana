import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AllIndiaServicesAct1951
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("2A", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(1A)", "(2)"]),
    ("7", [""])]


/-- All India Services Act, 1951: every section's subdivision paths. Source: India Code the-all-india-services-act-1951. -/
def index : ActIndex := {
  id := "all-india-services-act-1951", title := "All India Services Act, 1951",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AllIndiaServicesAct1951
