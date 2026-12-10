import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PreventionOfDamageToPublicPropertyAct1984
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(b)(i)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(2)"])]


/-- Prevention of Damage to Public Property Act, 1984: every section's subdivision paths. Source: India Code the-prevention-of-damage-to-public-property-act-1984. -/
def index : ActIndex := {
  id := "prevention-of-damage-to-public-property-act-1984", title := "Prevention of Damage to Public Property Act, 1984",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PreventionOfDamageToPublicPropertyAct1984
