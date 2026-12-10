import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndianTollsArmyAndAirForceAct1901
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(g)", "(h)", "(i)"]),
    ("3", ["", "(a)", "(a)(i)", "(a)(i)#2", "(a)(i)#3", "(a)(i)#4"]),
    ("4", ["(1)", "(1)(a)", "(2)"]),
    ("5", [""]),
    ("6", ["(1)"]),
    ("7", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("8", [""])]


/-- Indian Tolls Army and Air Force Act, 1901: every section's subdivision paths. Source: India Code the-indian-tolls-army-and-air-force-act-1901. -/
def index : ActIndex := {
  id := "indian-tolls-army-and-air-force-act-1901", title := "Indian Tolls Army and Air Force Act, 1901",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["1"] := by decide +kernel

end IndiaLaw.Corpus.A.IndianTollsArmyAndAirForceAct1901
