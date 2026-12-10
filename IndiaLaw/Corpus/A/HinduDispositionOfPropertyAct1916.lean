import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.HinduDispositionOfPropertyAct1916
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", ["", "(a)"]),
    ("4", ["", "(a)"])]


/-- Hindu Disposition of Property Act, 1916: every section's subdivision paths. Source: India Code the-hindu-disposition-of-property-act-1916. -/
def index : ActIndex := {
  id := "hindu-disposition-of-property-act-1916", title := "Hindu Disposition of Property Act, 1916",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.HinduDispositionOfPropertyAct1916
