import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ImmigrantsExpulsionFromAssamAct1950
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)"]),
    ("3", ["", "(a)"]),
    ("4", [""]),
    ("5", ["", "(a)"]),
    ("6", [""])]


/-- Immigrants Expulsion From Assam Act, 1950: every section's subdivision paths. Source: India Code the-immigrants-expulsion-from-assam-act-1950. -/
def index : ActIndex := {
  id := "immigrants-expulsion-from-assam-act-1950", title := "Immigrants Expulsion From Assam Act, 1950",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ImmigrantsExpulsionFromAssamAct1950
