import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BombayRentFreeEstatesAct1851
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""])]


/-- Bombay Rent Free Estates Act, 1851: every section's subdivision paths. Source: India Code the-bombay-rent-free-estates-act-1851. -/
def index : ActIndex := {
  id := "bombay-rent-free-estates-act-1851", title := "Bombay Rent Free Estates Act, 1851",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BombayRentFreeEstatesAct1851
