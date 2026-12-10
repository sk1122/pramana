import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MadrasCivilCourtsAct1873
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
    ("24A", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", ["(1)", "(2)", "(3)"]),
    ("30", [""])]


/-- Madras Civil Courts Act, 1873: every section's subdivision paths. Source: India Code the-madras-civil-courts-act-1873. -/
def index : ActIndex := {
  id := "madras-civil-courts-act-1873", title := "Madras Civil Courts Act, 1873",
  sections := s1}

theorem section_count : index.sections.length = 31 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MadrasCivilCourtsAct1873
