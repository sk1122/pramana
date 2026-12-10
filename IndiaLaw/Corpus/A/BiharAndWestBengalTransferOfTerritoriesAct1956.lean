import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BiharAndWestBengalTransferOfTerritoriesAct1956
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)"]),
    ("3", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("4", ["", "(a)", "(b)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)", "(3)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(2)"]),
    ("16", ["(1)", "(1)(a)", "(2)"]),
    ("17", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(4)(a)"]),
    ("18", [""]),
    ("19", ["", "(a)", "(b)"]),
    ("20", ["(1)", "(2)"]),
    ("21", [""]),
    ("22", ["(1)", "(2)", "(3)"]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", ["(1)", "(2)"]),
    ("28", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("29", [""]),
    ("30", [""]),
    ("31", [""]),
    ("32", [""]),
    ("33", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(2)(a)", "(3)"]),
    ("34", ["", "(a)", "(b)"]),
    ("35", ["", "(a)"]),
    ("36", [""]),
    ("37", [""]),
    ("38", [""]),
    ("39", ["(1)", "(2)"]),
    ("40", ["(1)", "(2)"]),
    ("41", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("42", [""]),
    ("43", [""]),
    ("44", [""]),
    ("45", [""]),
    ("46", [""]),
    ("47", [""]),
    ("48", ["(1)", "(1)(a)", "(2)", "(3)", "(3)(a)", "(3)(a)(i)"]),
    ("49", [""]),
    ("50", [""]),
    ("51", [""]),
    ("52", ["(1)", "(2)", "(1)#2", "(2)#2", "(2)(ii)"])]


/-- Bihar and West Bengal Transfer of Territories Act, 1956: every section's subdivision paths. Source: India Code the-bihar-and-west-bengal-transfer-of-territories-act-1956. -/
def index : ActIndex := {
  id := "bihar-and-west-bengal-transfer-of-territories-act-1956", title := "Bihar and West Bengal Transfer of Territories Act, 1956",
  sections := s1}

theorem section_count : index.sections.length = 52 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BiharAndWestBengalTransferOfTerritoriesAct1956
