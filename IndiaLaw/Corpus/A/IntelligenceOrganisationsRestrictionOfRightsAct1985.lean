import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IntelligenceOrganisationsRestrictionOfRightsAct1985
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", ["(1)", "(1)(a)", "(1)(e)", "(2)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(2)"])]


/-- Intelligence Organisations Restriction of Rights Act, 1985: every section's subdivision paths. Source: India Code the-intelligence-organisations-restriction-of-rights-act-1985. -/
def index : ActIndex := {
  id := "intelligence-organisations-restriction-of-rights-act-1985", title := "Intelligence Organisations Restriction of Rights Act, 1985",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.IntelligenceOrganisationsRestrictionOfRightsAct1985
