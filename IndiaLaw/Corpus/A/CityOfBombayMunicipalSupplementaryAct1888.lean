import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CityOfBombayMunicipalSupplementaryAct1888
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["", "(a)"]),
    ("2", ["(1)", "(2)"]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("5", [""])]


/-- City of Bombay Municipal Supplementary Act, 1888: every section's subdivision paths. Source: India Code the-city-of-bombay-municipal-supplementary-act-1888. -/
def index : ActIndex := {
  id := "city-of-bombay-municipal-supplementary-act-1888", title := "City of Bombay Municipal Supplementary Act, 1888",
  sections := s1}

theorem section_count : index.sections.length = 5 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CityOfBombayMunicipalSupplementaryAct1888
