import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ChutiaNagpurEncumberedEstatesAct1876
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", ["", "(b)", "(c)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["", "(a)"]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""])]


/-- Chutia Nagpur Encumbered Estates Act, 1876: every section's subdivision paths. Source: India Code the-chutia-nagpur-encumbered-estates-act-1876. -/
def index : ActIndex := {
  id := "chutia-nagpur-encumbered-estates-act-1876", title := "Chutia Nagpur Encumbered Estates Act, 1876",
  sections := s1}

theorem section_count : index.sections.length = 24 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ChutiaNagpurEncumberedEstatesAct1876
