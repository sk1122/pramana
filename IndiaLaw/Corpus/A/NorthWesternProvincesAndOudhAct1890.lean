import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NorthWesternProvincesAndOudhAct1890
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("5", ["(1)", "(2)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)"]),
    ("9", ["(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(4)", "(5)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(3)"]),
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
    ("52", [""]),
    ("53", [""]),
    ("54", [""]),
    ("55", [""]),
    ("56", [""]),
    ("57", [""]),
    ("58", [""]),
    ("59", [""]),
    ("60", [""]),
    ("61", [""]),
    ("62", [""]),
    ("63", ["(1)", "(2)"])]


/-- North Western Provinces and Oudh Act, 1890: every section's subdivision paths. Source: India Code the-north-western-provinces-and-oudh-act-1890. -/
def index : ActIndex := {
  id := "north-western-provinces-and-oudh-act-1890", title := "North Western Provinces and Oudh Act, 1890",
  sections := s1}

theorem section_count : index.sections.length = 61 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["9"] := by decide +kernel

end IndiaLaw.Corpus.A.NorthWesternProvincesAndOudhAct1890
