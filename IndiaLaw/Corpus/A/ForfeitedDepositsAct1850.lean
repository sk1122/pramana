import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ForfeitedDepositsAct1850
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""])]


/-- Forfeited Deposits Act, 1850: every section's subdivision paths. Source: India Code the-forfeited-deposits-act-1850. -/
def index : ActIndex := {
  id := "forfeited-deposits-act-1850", title := "Forfeited Deposits Act, 1850",
  sections := s1}

theorem section_count : index.sections.length = 2 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ForfeitedDepositsAct1850
