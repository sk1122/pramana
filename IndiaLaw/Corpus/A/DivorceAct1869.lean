import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DivorceAct1869
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(1)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(ee)", "(2)", "(3)", "(4)", "(5)", "(8)", "(9)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", ["(1)", "(1)(i)", "(2)", "(1)#2", "(2)#2"]),
    ("11", ["", "(a)", "(b)", "(c)"]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("17A", [""]),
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
    ("62", [""])]


/-- Divorce Act, 1869: every section's subdivision paths. Source: India Code the-divorce-act-1869. -/
def index : ActIndex := {
  id := "divorce-act-1869", title := "Divorce Act, 1869",
  sections := s1}

theorem section_count : index.sections.length = 62 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["2"] := by decide +kernel

end IndiaLaw.Corpus.A.DivorceAct1869
