import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.HinduGainsOfLearningAct1930
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", ["", "(a)"]),
    ("4", ["", "(a)"])]


/-- Hindu Gains of Learning Act, 1930: every section's subdivision paths. Source: India Code the-hindu-gains-of-learning-act-1930. -/
def index : ActIndex := {
  id := "hindu-gains-of-learning-act-1930", title := "Hindu Gains of Learning Act, 1930",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.HinduGainsOfLearningAct1930
