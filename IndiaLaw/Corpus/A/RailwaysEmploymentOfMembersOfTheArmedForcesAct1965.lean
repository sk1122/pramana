import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RailwaysEmploymentOfMembersOfTheArmedForcesAct1965
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)"])]


/-- Railways Employment of Members of the Armed Forces Act, 1965: every section's subdivision paths. Source: India Code the-railways-employment-of-members-of-the-armed-forces-act-1965. -/
def index : ActIndex := {
  id := "railways-employment-of-members-of-the-armed-forces-act-1965", title := "Railways Employment of Members of the Armed Forces Act, 1965",
  sections := s1}

theorem section_count : index.sections.length = 5 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RailwaysEmploymentOfMembersOfTheArmedForcesAct1965
