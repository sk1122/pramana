import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PresidentDischargeOfFunctionsAct1969
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(a)(i)", "(3)(a)(ii)", "(4)"])]


/-- President Discharge of Functions Act, 1969: every section's subdivision paths. Source: India Code the-president-discharge-of-functions-act-1969. -/
def index : ActIndex := {
  id := "president-discharge-of-functions-act-1969", title := "President Discharge of Functions Act, 1969",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PresidentDischargeOfFunctionsAct1969
