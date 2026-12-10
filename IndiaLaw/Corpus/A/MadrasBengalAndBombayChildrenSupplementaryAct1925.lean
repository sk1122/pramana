import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MadrasBengalAndBombayChildrenSupplementaryAct1925
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""])]


/-- Madras Bengal and Bombay Children Supplementary Act, 1925: every section's subdivision paths. Source: India Code the-madras-bengal-and-bombay-children-supplementary-act-1925. -/
def index : ActIndex := {
  id := "madras-bengal-and-bombay-children-supplementary-act-1925", title := "Madras Bengal and Bombay Children Supplementary Act, 1925",
  sections := s1}

theorem section_count : index.sections.length = 2 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MadrasBengalAndBombayChildrenSupplementaryAct1925
