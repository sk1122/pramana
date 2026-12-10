import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.WarehousingCorporationsSupplementaryAct1965
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", [""])]


/-- Warehousing Corporations Supplementary Act, 1965: every section's subdivision paths. Source: India Code the-warehousing-corporations-supplementary-act-1965. -/
def index : ActIndex := {
  id := "warehousing-corporations-supplementary-act-1965", title := "Warehousing Corporations Supplementary Act, 1965",
  sections := s1}

theorem section_count : index.sections.length = 2 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.WarehousingCorporationsSupplementaryAct1965
