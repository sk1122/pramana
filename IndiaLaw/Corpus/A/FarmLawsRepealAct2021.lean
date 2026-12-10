import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.FarmLawsRepealAct2021
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", ["", "(ii)", "(a)", "(b)", "(c)"])]


/-- Farm Laws Repeal Act, 2021: every section's subdivision paths. Source: India Code the-farm-laws-repeal-act-2021. -/
def index : ActIndex := {
  id := "farm-laws-repeal-act-2021", title := "Farm Laws Repeal Act, 2021",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.FarmLawsRepealAct2021
