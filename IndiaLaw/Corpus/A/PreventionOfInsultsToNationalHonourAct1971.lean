import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PreventionOfInsultsToNationalHonourAct1971
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(a)(i)"]),
    ("3", ["", "(a)"]),
    ("3A", [""])]


/-- Prevention of Insults to National Honour Act, 1971: every section's subdivision paths. Source: India Code the-prevention-of-insults-to-national-honour-act-1971. -/
def index : ActIndex := {
  id := "prevention-of-insults-to-national-honour-act-1971", title := "Prevention of Insults to National Honour Act, 1971",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PreventionOfInsultsToNationalHonourAct1971
