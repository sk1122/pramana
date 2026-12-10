import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ProvisionalCollectionOfTaxesAct2023
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("5", ["(1)", "(2)"]),
    ("6", [""])]


/-- Provisional Collection of Taxes Act, 2023: every section's subdivision paths. Source: India Code the-provisional-collection-of-taxes-act-2023. -/
def index : ActIndex := {
  id := "provisional-collection-of-taxes-act-2023", title := "Provisional Collection of Taxes Act, 2023",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ProvisionalCollectionOfTaxesAct2023
