import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.OudhTaluqdarSReliefAct1870
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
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
    ("19", [""]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""])]


/-- Oudh Taluqdar S Relief Act, 1870: every section's subdivision paths. Source: India Code the-oudh-taluqdar-s-relief-act-1870. -/
def index : ActIndex := {
  id := "oudh-taluqdar-s-relief-act-1870", title := "Oudh Taluqdar S Relief Act, 1870",
  sections := s1}

theorem section_count : index.sections.length = 25 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.OudhTaluqdarSReliefAct1870
