import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.LifeInsuranceCorporationModificationOfSettlementsAct1976
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(b)(i)", "(b)(ii)", "(c)", "(c)(i)"]),
    ("3", [""])]


/-- Life Insurance Corporation Modification of Settlements Act, 1976: every section's subdivision paths. Source: India Code the-life-insurance-corporation-modification-of-settlements-act-1976. -/
def index : ActIndex := {
  id := "life-insurance-corporation-modification-of-settlements-act-1976", title := "Life Insurance Corporation Modification of Settlements Act, 1976",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.LifeInsuranceCorporationModificationOfSettlementsAct1976
