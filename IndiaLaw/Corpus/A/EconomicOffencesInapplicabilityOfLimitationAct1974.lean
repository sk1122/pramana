import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.EconomicOffencesInapplicabilityOfLimitationAct1974
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(i)"])]


/-- Economic Offences Inapplicability of Limitation Act, 1974: every section's subdivision paths. Source: India Code the-economic-offences-inapplicability-of-limitation-act-1974. -/
def index : ActIndex := {
  id := "economic-offences-inapplicability-of-limitation-act-1974", title := "Economic Offences Inapplicability of Limitation Act, 1974",
  sections := s1}

theorem section_count : index.sections.length = 2 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.EconomicOffencesInapplicabilityOfLimitationAct1974
