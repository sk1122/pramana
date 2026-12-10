import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalCapitalTerritoryOfDelhiRecognitionOfPropertyRightsOfResidentsInUnauthorisedColoniesAct2019
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("6", ["(i)"])]


/-- National Capital Territory of Delhi Recognition of Property Rights of Residents in Unauthorised Colonies Act, 2019: every section's subdivision paths. Source: India Code the-national-capital-territory-of-delhi-recognition-of-property-rights-of-residents-in-unauthorised-colonies-act-2019. -/
def index : ActIndex := {
  id := "national-capital-territory-of-delhi-recognition-of-property-rights-of-residents-in-unauthorised-colonies-act-2019", title := "National Capital Territory of Delhi Recognition of Property Rights of Residents in Unauthorised Colonies Act, 2019",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NationalCapitalTerritoryOfDelhiRecognitionOfPropertyRightsOfResidentsInUnauthorisedColoniesAct2019
