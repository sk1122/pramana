import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.KingOfOudhSEstateAct1888
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["", "(a)", "(b)"]),
    ("2", ["", "(a)"])]


/-- King of Oudh S Estate Act, 1888: every section's subdivision paths. Source: India Code the-king-of-oudh-s-estate-act-1888. -/
def index : ActIndex := {
  id := "king-of-oudh-s-estate-act-1888", title := "King of Oudh S Estate Act, 1888",
  sections := s1}

theorem section_count : index.sections.length = 2 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.KingOfOudhSEstateAct1888
