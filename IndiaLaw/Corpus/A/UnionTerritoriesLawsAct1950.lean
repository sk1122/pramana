import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.UnionTerritoriesLawsAct1950
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2A)", "(3)"]),
    ("4", ["", "(a)"])]


/-- Union Territories Laws Act, 1950: every section's subdivision paths. Source: India Code the-union-territories-laws-act-1950. -/
def index : ActIndex := {
  id := "union-territories-laws-act-1950", title := "Union Territories Laws Act, 1950",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.UnionTerritoriesLawsAct1950
