import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndianReserveForcesAct1888
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", [""]),
    ("3", [""]),
    ("4", ["(1)", "(2)"]),
    ("5", [""]),
    ("6", ["(1)", "(1)(a)", "(1)(a)(i)", "(2)", "(3)"]),
    ("7", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("8", [""])]


/-- Indian Reserve Forces Act, 1888: every section's subdivision paths. Source: India Code the-indian-reserve-forces-act-1888. -/
def index : ActIndex := {
  id := "indian-reserve-forces-act-1888", title := "Indian Reserve Forces Act, 1888",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.IndianReserveForcesAct1888
