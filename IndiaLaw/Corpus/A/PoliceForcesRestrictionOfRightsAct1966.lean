import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PoliceForcesRestrictionOfRightsAct1966
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)", "(3)(a)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", ["(1)", "(1)(a)", "(2)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)"])]


/-- Police Forces Restriction of Rights Act, 1966: every section's subdivision paths. Source: India Code the-police-forces-restriction-of-rights-act-1966. -/
def index : ActIndex := {
  id := "police-forces-restriction-of-rights-act-1966", title := "Police Forces Restriction of Rights Act, 1966",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PoliceForcesRestrictionOfRightsAct1966
