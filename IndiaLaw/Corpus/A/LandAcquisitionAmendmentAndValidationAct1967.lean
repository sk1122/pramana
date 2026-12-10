import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.LandAcquisitionAmendmentAndValidationAct1967
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(a)(ii)", "(1)(a)(iii)", "(1)(b)", "(2)", "(3)"]),
    ("5", ["(1)", "(2)"])]


/-- Land Acquisition Amendment and Validation Act, 1967: every section's subdivision paths. Source: India Code the-land-acquisition-amendment-and-validation-act-1967. -/
def index : ActIndex := {
  id := "land-acquisition-amendment-and-validation-act-1967", title := "Land Acquisition Amendment and Validation Act, 1967",
  sections := s1}

theorem section_count : index.sections.length = 5 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.LandAcquisitionAmendmentAndValidationAct1967
