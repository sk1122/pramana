import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ShillongRifleRangeAndUmlongCantonmentsAssimilationOfLawsAct1954
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(c)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["", "(2)"])]


/-- Shillong Rifle Range and Umlong Cantonments Assimilation of Laws Act, 1954: every section's subdivision paths. Source: India Code the-shillong-rifle-range-and-umlong-cantonments-assimilation-of-laws-act-1954. -/
def index : ActIndex := {
  id := "shillong-rifle-range-and-umlong-cantonments-assimilation-of-laws-act-1954", title := "Shillong Rifle Range and Umlong Cantonments Assimilation of Laws Act, 1954",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["4"] := by decide +kernel

end IndiaLaw.Corpus.A.ShillongRifleRangeAndUmlongCantonmentsAssimilationOfLawsAct1954
