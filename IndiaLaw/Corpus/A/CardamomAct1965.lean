import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CardamomAct1965
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", [""]),
    ("3", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", [""]),
    ("21", [""]),
    ("22", [""])]


/-- Cardamom Act, 1965: every section's subdivision paths. Source: India Code the-cardamom-act-1965. -/
def index : ActIndex := {
  id := "cardamom-act-1965", title := "Cardamom Act, 1965",
  sections := s1}

theorem section_count : index.sections.length = 14 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CardamomAct1965
