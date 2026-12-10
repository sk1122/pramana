import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ParsiMarriageAndDivorceAct1936
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(1)", "(2)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(c)(i)", "(4)(e)", "(4)(f)", "(5)", "(6)", "(8)"]),
    ("3", ["(1)", "(1)(a)", "(2)"]),
    ("4", ["(1)", "(2)"]),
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
    ("19", ["", "(a)", "(b)", "(c)"]),
    ("20", ["", "(a)", "(b)", "(c)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", ["(1)", "(2)"]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", ["(1)", "(2)", "(3)"]),
    ("30", [""]),
    ("31", [""]),
    ("32", ["", "(a)", "(b)", "(bb)", "(a)#2", "(b)#2", "(c)", "(d)", "(dd)", "(e)", "(f)", "(g)", "(h)", "(j)"]),
    ("32A", ["(1)", "(1)(i)", "(2)"]),
    ("32B", ["(1)", "(2)"]),
    ("33", [""]),
    ("34", [""]),
    ("35", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("36", [""]),
    ("37", [""]),
    ("38", [""]),
    ("39", [""]),
    ("40", ["(1)", "(2)", "(3)"]),
    ("41", [""]),
    ("42", [""]),
    ("43", ["(1)", "(2)"]),
    ("44", [""]),
    ("45", [""]),
    ("46", [""]),
    ("47", ["(1)", "(1)(a)", "(2)"]),
    ("48", [""]),
    ("49", [""]),
    ("50", [""]),
    ("51", [""]),
    ("52", ["(1)", "(2)"]),
    ("53", [""])]


/-- Parsi Marriage and Divorce Act, 1936: every section's subdivision paths. Source: India Code the-parsi-marriage-and-divorce-act-1936. -/
def index : ActIndex := {
  id := "parsi-marriage-and-divorce-act-1936", title := "Parsi Marriage and Divorce Act, 1936",
  sections := s1}

theorem section_count : index.sections.length = 55 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["2"] := by decide +kernel

end IndiaLaw.Corpus.A.ParsiMarriageAndDivorceAct1936
