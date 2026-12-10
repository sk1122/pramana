import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NorthernIndiaCanalAndDrainageAct1873
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", ["", "(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)"]),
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
    ("23", ["", "(a)"]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", ["", "(i)", "(ii)", "(iii)", "(1)", "(2)", "(3)", "(4)", "(5)", "(1)#2", "(2)#2", "(2)(i)", "(3)#2", "(4)#2", "(5)#2", "(6)", "(1)#3", "(2)#3", "(3)#3", "(3)(i)", "(1)#4", "(2)#4", "(2)(a)", "(3)#4", "(4)#3"]),
    ("31", [""]),
    ("32", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("33", [""]),
    ("34", [""]),
    ("35", [""]),
    ("36", ["", "(1)", "(1)(i)", "(2)"]),
    ("38", [""]),
    ("39", [""]),
    ("40", [""]),
    ("41", [""]),
    ("42", [""]),
    ("43", [""]),
    ("44", [""]),
    ("45", [""]),
    ("46", [""]),
    ("47", ["", "(a)"]),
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
    ("63", [""]),
    ("64", ["", "(a)"]),
    ("65", ["", "(a)", "(b)"]),
    ("66", [""]),
    ("67", [""]),
    ("68", [""]),
    ("69", [""]),
    ("70", [""]),
    ("71", [""]),
    ("72", [""]),
    ("73", [""]),
    ("74", [""]),
    ("75", ["", "(i)", "(ii)", "(iii)", "(3)"])]


/-- Northern India Canal and Drainage Act, 1873: every section's subdivision paths. Source: India Code the-northern-india-canal-and-drainage-act-1873. -/
def index : ActIndex := {
  id := "northern-india-canal-and-drainage-act-1873", title := "Northern India Canal and Drainage Act, 1873",
  sections := s1}

theorem section_count : index.sections.length = 74 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["75"] := by decide +kernel

end IndiaLaw.Corpus.A.NorthernIndiaCanalAndDrainageAct1873
