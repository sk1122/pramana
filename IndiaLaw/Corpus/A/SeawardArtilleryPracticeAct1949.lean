import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SeawardArtilleryPracticeAct1949
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("3A", [""]),
    ("4", ["(1)", "(2)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("7", ["", "(a)"]),
    ("8", ["(1)", "(2)", "(1)#2", "(2)#2", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)"])]


/-- Seaward Artillery Practice Act, 1949: every section's subdivision paths. Source: India Code the-seaward-artillery-practice-act-1949. -/
def index : ActIndex := {
  id := "seaward-artillery-practice-act-1949", title := "Seaward Artillery Practice Act, 1949",
  sections := s1}

theorem section_count : index.sections.length = 9 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SeawardArtilleryPracticeAct1949
