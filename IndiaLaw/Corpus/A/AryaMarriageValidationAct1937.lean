import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AryaMarriageValidationAct1937
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", [""])]


/-- Arya Marriage Validation Act, 1937: every section's subdivision paths. Source: India Code the-arya-marriage-validation-act-1937. -/
def index : ActIndex := {
  id := "arya-marriage-validation-act-1937", title := "Arya Marriage Validation Act, 1937",
  sections := s1}

theorem section_count : index.sections.length = 2 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AryaMarriageValidationAct1937
