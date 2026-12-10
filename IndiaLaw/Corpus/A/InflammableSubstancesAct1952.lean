import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.InflammableSubstancesAct1952
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)"]),
    ("5", [""]),
    ("6", [""])]


/-- Inflammable Substances Act, 1952: every section's subdivision paths. Source: India Code the-inflammable-substances-act-1952. -/
def index : ActIndex := {
  id := "inflammable-substances-act-1952", title := "Inflammable Substances Act, 1952",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.InflammableSubstancesAct1952
