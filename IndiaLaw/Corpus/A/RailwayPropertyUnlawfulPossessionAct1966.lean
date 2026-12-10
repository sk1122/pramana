import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RailwayPropertyUnlawfulPossessionAct1966
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("3", ["", "(a)", "(b)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("9", ["(1)", "(2)", "(3)", "(4)"]),
    ("10", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("16", ["(1)", "(2)", "(3)"])]


/-- Railway Property Unlawful Possession Act, 1966: every section's subdivision paths. Source: India Code the-railway-property-unlawful-possession-act-1966. -/
def index : ActIndex := {
  id := "railway-property-unlawful-possession-act-1966", title := "Railway Property Unlawful Possession Act, 1966",
  sections := s1}

theorem section_count : index.sections.length = 15 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RailwayPropertyUnlawfulPossessionAct1966
