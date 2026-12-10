import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DestructiveInsectsAndPestsAmendmentAndValidationAct1992
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["(1)", "(1)(i)", "(1)(i)(a)", "(1)(i)(b)", "(1)(i)(c)", "(2)", "(2)(a)"]),
    ("4", ["(1)", "(2)"])]


/-- Destructive Insects and Pests Amendment and Validation Act, 1992: every section's subdivision paths. Source: India Code the-destructive-insects-and-pests-amendment-and-validation-act-1992. -/
def index : ActIndex := {
  id := "destructive-insects-and-pests-amendment-and-validation-act-1992", title := "Destructive Insects and Pests Amendment and Validation Act, 1992",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DestructiveInsectsAndPestsAmendmentAndValidationAct1992
