import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalCommissionForBackwardClassesRepealAct2018
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(2)", "(2)(i)", "(3)"])]


/-- National Commission for Backward Classes Repeal Act, 2018: every section's subdivision paths. Source: India Code the-national-commission-for-backward-classes-repeal-act-2018. -/
def index : ActIndex := {
  id := "national-commission-for-backward-classes-repeal-act-2018", title := "National Commission for Backward Classes Repeal Act, 2018",
  sections := s1}

theorem section_count : index.sections.length = 2 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NationalCommissionForBackwardClassesRepealAct2018
