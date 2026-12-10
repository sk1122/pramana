import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ChandigarhDelegationOfPowersAct1987
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", [""])]


/-- Chandigarh Delegation of Powers Act, 1987: every section's subdivision paths. Source: India Code the-chandigarh-delegation-of-powers-act-1987. -/
def index : ActIndex := {
  id := "chandigarh-delegation-of-powers-act-1987", title := "Chandigarh Delegation of Powers Act, 1987",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ChandigarhDelegationOfPowersAct1987
