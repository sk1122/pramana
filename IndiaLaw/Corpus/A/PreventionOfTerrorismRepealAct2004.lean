import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PreventionOfTerrorismRepealAct2004
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(2)", "(2)(a)", "(3)", "(3)(a)", "(4)", "(4)(a)", "(4)(b)", "(5)"]),
    ("3", ["(1)", "(2)"])]


/-- Prevention of Terrorism Repeal Act, 2004: every section's subdivision paths. Source: India Code the-prevention-of-terrorism-repeal-act-2004. -/
def index : ActIndex := {
  id := "prevention-of-terrorism-repeal-act-2004", title := "Prevention of Terrorism Repeal Act, 2004",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PreventionOfTerrorismRepealAct2004
