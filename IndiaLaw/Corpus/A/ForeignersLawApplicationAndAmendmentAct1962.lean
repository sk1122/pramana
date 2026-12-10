import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ForeignersLawApplicationAndAmendmentAct1962
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", ["(1)", "(2)"])]


/-- Foreigners Law Application and Amendment Act, 1962: every section's subdivision paths. Source: India Code the-foreigners-law-application-and-amendment-act-1962. -/
def index : ActIndex := {
  id := "foreigners-law-application-and-amendment-act-1962", title := "Foreigners Law Application and Amendment Act, 1962",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ForeignersLawApplicationAndAmendmentAct1962
