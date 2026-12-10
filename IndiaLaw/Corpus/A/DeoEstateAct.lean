import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DeoEstateAct
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", ["", "(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(8)(a)", "(8)(b)", "(9)"]),
    ("3", [""])]


/-- Deo Estate Act: every section's subdivision paths. Source: India Code the-deo-estate-act. -/
def index : ActIndex := {
  id := "deo-estate-act", title := "Deo Estate Act",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DeoEstateAct
