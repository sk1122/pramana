import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.KingOfOudhSEstateValidationAct1917
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["", "(a)", "(b)"]),
    ("2", ["", "(a)"])]


/-- King of Oudh S Estate Validation Act, 1917: every section's subdivision paths. Source: India Code the-king-of-oudh-s-estate-validation-act-1917. -/
def index : ActIndex := {
  id := "king-of-oudh-s-estate-validation-act-1917", title := "King of Oudh S Estate Validation Act, 1917",
  sections := s1}

theorem section_count : index.sections.length = 2 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.KingOfOudhSEstateValidationAct1917
