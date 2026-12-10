import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CoalIndiaRegulationOfTransfersAndValidationAct2000
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(b)(i)", "(b)(ii)", "(b)(iii)", "(b)(iv)", "(b)(v)", "(b)(vi)", "(b)(vii)", "(b)(viii)", "(c)"]),
    ("3", ["(1)", "(2)"]),
    ("4", [""])]


/-- Coal India Regulation of Transfers and Validation Act, 2000: every section's subdivision paths. Source: India Code the-coal-india-regulation-of-transfers-and-validation-act-2000. -/
def index : ActIndex := {
  id := "coal-india-regulation-of-transfers-and-validation-act-2000", title := "Coal India Regulation of Transfers and Validation Act, 2000",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CoalIndiaRegulationOfTransfersAndValidationAct2000
