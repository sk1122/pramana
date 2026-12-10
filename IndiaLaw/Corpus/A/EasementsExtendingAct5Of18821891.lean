import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.EasementsExtendingAct5Of18821891
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""])]


/-- Easements Extending Act 5 of 1882, 1891: every section's subdivision paths. Source: India Code the-easements-extending-act-5-of-1882-1891. -/
def index : ActIndex := {
  id := "easements-extending-act-5-of-1882-1891", title := "Easements Extending Act 5 of 1882, 1891",
  sections := s1}

theorem section_count : index.sections.length = 1 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.EasementsExtendingAct5Of18821891
