import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndianTreasureTroveAct1878
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["", "(i)", "(ii)"]),
    ("3", [""]),
    ("4", ["", "(a)", "(b)", "(c)"]),
    ("5", ["", "(a)", "(b)"]),
    ("6", [""]),
    ("7", ["", "(a)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["", "(a)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["", "(2)"]),
    ("20", [""]),
    ("21", [""])]


/-- Indian Treasure Trove Act, 1878: every section's subdivision paths. Source: India Code the-indian-treasure-trove-act-1878. -/
def index : ActIndex := {
  id := "indian-treasure-trove-act-1878", title := "Indian Treasure Trove Act, 1878",
  sections := s1}

theorem section_count : index.sections.length = 20 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["19"] := by decide +kernel

end IndiaLaw.Corpus.A.IndianTreasureTroveAct1878
