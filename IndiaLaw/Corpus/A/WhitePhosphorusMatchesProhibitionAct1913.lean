import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.WhitePhosphorusMatchesProhibitionAct1913
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", [""]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)"])]


/-- White Phosphorus Matches Prohibition Act, 1913: every section's subdivision paths. Source: India Code the-white-phosphorus-matches-prohibition-act-1913. -/
def index : ActIndex := {
  id := "white-phosphorus-matches-prohibition-act-1913", title := "White Phosphorus Matches Prohibition Act, 1913",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.WhitePhosphorusMatchesProhibitionAct1913
