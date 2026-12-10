import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PowersOfAttorneyAct1882
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("1A", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", ["(a)"]),
    ("5", [""])]


/-- Powers of Attorney Act, 1882: every section's subdivision paths. Source: India Code the-powers-of-attorney-act-1882. -/
def index : ActIndex := {
  id := "powers-of-attorney-act-1882", title := "Powers of Attorney Act, 1882",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PowersOfAttorneyAct1882
