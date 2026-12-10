import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.UnionTerritoriesStampAndCourtFeesLawsAct1961
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", ["(a)"]),
    ("5", ["(a)"]),
    ("6", [""])]


/-- Union Territories Stamp and Court Fees Laws Act, 1961: every section's subdivision paths. Source: India Code the-union-territories-stamp-and-court-fees-laws-act-1961. -/
def index : ActIndex := {
  id := "union-territories-stamp-and-court-fees-laws-act-1961", title := "Union Territories Stamp and Court Fees Laws Act, 1961",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.UnionTerritoriesStampAndCourtFeesLawsAct1961
