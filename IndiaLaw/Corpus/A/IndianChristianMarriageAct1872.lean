import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndianChristianMarriageAct1872
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("6", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["", "(a)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", ["", "(a)"]),
    ("19", [""]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", [""]),
    ("31", [""]),
    ("32", [""]),
    ("33", [""]),
    ("34", [""]),
    ("35", [""]),
    ("36", [""]),
    ("37", [""]),
    ("38", [""]),
    ("39", [""]),
    ("40", [""]),
    ("41", [""]),
    ("42", [""]),
    ("43", [""]),
    ("44", [""]),
    ("45", [""]),
    ("46", [""]),
    ("47", [""]),
    ("48", [""]),
    ("49", [""]),
    ("50", [""]),
    ("51", [""]),
    ("53", [""]),
    ("54", [""]),
    ("55", [""]),
    ("56", [""]),
    ("57", [""]),
    ("58", [""]),
    ("59", [""]),
    ("60", [""]),
    ("61", [""]),
    ("62", ["(1)"]),
    ("63", [""]),
    ("64", [""]),
    ("65", [""]),
    ("66", ["", "(a)"]),
    ("67", [""]),
    ("68", [""]),
    ("69", [""]),
    ("70", [""]),
    ("71", [""]),
    ("72", [""]),
    ("73", [""]),
    ("74", [""]),
    ("75", [""]),
    ("76", [""]),
    ("77", [""]),
    ("78", [""]),
    ("79", [""]),
    ("80", [""]),
    ("81", [""]),
    ("82", [""]),
    ("83", ["(1)", "(2)"]),
    ("84", [""]),
    ("85", [""])]

def s2 : List (String × List String) := [
    ("86", [""]),
    ("87", [""]),
    ("88", [""])]


/-- Indian Christian Marriage Act, 1872: every section's subdivision paths. Source: India Code the-indian-christian-marriage-act-1872. -/
def index : ActIndex := {
  id := "indian-christian-marriage-act-1872", title := "Indian Christian Marriage Act, 1872",
  sections := s1 ++ s2}

theorem section_count : index.sections.length = 83 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.IndianChristianMarriageAct1872
