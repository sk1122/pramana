import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.TransferOfPrisonersAct1950
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", ["(1)", "(1)(a)", "(2)"])]


/-- Transfer of Prisoners Act, 1950: every section's subdivision paths. Source: India Code the-transfer-of-prisoners-act-1950. -/
def index : ActIndex := {
  id := "transfer-of-prisoners-act-1950", title := "Transfer of Prisoners Act, 1950",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.TransferOfPrisonersAct1950
