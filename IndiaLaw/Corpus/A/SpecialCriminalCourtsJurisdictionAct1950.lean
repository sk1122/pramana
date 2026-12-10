import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SpecialCriminalCourtsJurisdictionAct1950
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(2)"])]


/-- Special Criminal Courts Jurisdiction Act, 1950: every section's subdivision paths. Source: India Code the-special-criminal-courts-jurisdiction-act-1950. -/
def index : ActIndex := {
  id := "special-criminal-courts-jurisdiction-act-1950", title := "Special Criminal Courts Jurisdiction Act, 1950",
  sections := s1}

theorem section_count : index.sections.length = 5 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SpecialCriminalCourtsJurisdictionAct1950
