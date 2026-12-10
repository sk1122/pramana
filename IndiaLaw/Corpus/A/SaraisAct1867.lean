import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SaraisAct1867
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["", "(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""])]


/-- Sarais Act, 1867: every section's subdivision paths. Source: India Code the-sarais-act-1867. -/
def index : ActIndex := {
  id := "sarais-act-1867", title := "Sarais Act, 1867",
  sections := s1}

theorem section_count : index.sections.length = 17 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SaraisAct1867
