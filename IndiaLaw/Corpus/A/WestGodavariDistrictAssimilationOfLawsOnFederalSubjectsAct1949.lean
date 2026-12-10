import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.WestGodavariDistrictAssimilationOfLawsOnFederalSubjectsAct1949
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", ["(1)", "(2)"]),
    ("4", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""])]


/-- West Godavari District Assimilation of Laws on Federal Subjects Act, 1949: every section's subdivision paths. Source: India Code the-west-godavari-district-assimilation-of-laws-on-federal-subjects-act-1949. -/
def index : ActIndex := {
  id := "west-godavari-district-assimilation-of-laws-on-federal-subjects-act-1949", title := "West Godavari District Assimilation of Laws on Federal Subjects Act, 1949",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.WestGodavariDistrictAssimilationOfLawsOnFederalSubjectsAct1949
