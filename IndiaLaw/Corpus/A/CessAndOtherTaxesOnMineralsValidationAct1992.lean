import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CessAndOtherTaxesOnMineralsValidationAct1992
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(2)", "(3)"]),
    ("3", ["(1)", "(2)"])]


/-- Cess and Other Taxes on Minerals Validation Act, 1992: every section's subdivision paths. Source: India Code the-cess-and-other-taxes-on-minerals-validation-act-1992. -/
def index : ActIndex := {
  id := "cess-and-other-taxes-on-minerals-validation-act-1992", title := "Cess and Other Taxes on Minerals Validation Act, 1992",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CessAndOtherTaxesOnMineralsValidationAct1992
