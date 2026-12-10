import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.LushaiHillsDistrictChangeOfNameAct1954
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)"]),
    ("4", [""])]


/-- Lushai Hills District Change of Name Act, 1954: every section's subdivision paths. Source: India Code the-lushai-hills-district-change-of-name-act-1954. -/
def index : ActIndex := {
  id := "lushai-hills-district-change-of-name-act-1954", title := "Lushai Hills District Change of Name Act, 1954",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.LushaiHillsDistrictChangeOfNameAct1954
