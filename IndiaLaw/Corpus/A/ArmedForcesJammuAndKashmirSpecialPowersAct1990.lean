import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ArmedForcesJammuAndKashmirSpecialPowersAct1990
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", ["", "(a)", "(b)"]),
    ("4", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)"])]


/-- Armed Forces Jammu and Kashmir Special Powers Act, 1990: every section's subdivision paths. Source: India Code the-armed-forces-jammu-and-kashmir-special-powers-act-1990. -/
def index : ActIndex := {
  id := "armed-forces-jammu-and-kashmir-special-powers-act-1990", title := "Armed Forces Jammu and Kashmir Special Powers Act, 1990",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ArmedForcesJammuAndKashmirSpecialPowersAct1990
