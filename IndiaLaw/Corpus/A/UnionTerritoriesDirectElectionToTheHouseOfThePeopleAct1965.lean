import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.UnionTerritoriesDirectElectionToTheHouseOfThePeopleAct1965
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""])]


/-- Union Territories Direct Election to the House of the People Act, 1965: every section's subdivision paths. Source: India Code the-union-territories-direct-election-to-the-house-of-the-people-act-1965. -/
def index : ActIndex := {
  id := "union-territories-direct-election-to-the-house-of-the-people-act-1965", title := "Union Territories Direct Election to the House of the People Act, 1965",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.UnionTerritoriesDirectElectionToTheHouseOfThePeopleAct1965
