import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PunjabLawsAct1872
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
    ("8A", [""]),
    ("8B", [""]),
    ("8C", [""]),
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
    ("39A", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)"]),
    ("39B", [""]),
    ("39C", [""]),
    ("39D", [""]),
    ("39E", [""]),
    ("39F", [""]),
    ("39G", [""]),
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
    ("50A", ["(1)", "(1)(b)", "(2)"]),
    ("50B", [""]),
    ("51", [""]),
    ("52", [""])]


/-- Punjab Laws Act, 1872: every section's subdivision paths. Source: India Code the-punjab-laws-act-1872. -/
def index : ActIndex := {
  id := "punjab-laws-act-1872", title := "Punjab Laws Act, 1872",
  sections := s1}

theorem section_count : index.sections.length = 64 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PunjabLawsAct1872
