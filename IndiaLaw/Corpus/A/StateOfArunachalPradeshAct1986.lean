import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.StateOfArunachalPradeshAct1986
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["(1)", "(1)(a)", "(2)", "(3)", "(3)(a)"]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(5)"]),
    ("15", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("16", [""]),
    ("17", [""]),
    ("18", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("19", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)"]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", ["(1)", "(2)", "(3)"]),
    ("25", [""]),
    ("26", ["(1)", "(2)"]),
    ("27", ["", "(a)"]),
    ("28", [""]),
    ("29", [""]),
    ("30", ["(1)", "(2)"]),
    ("31", ["(1)", "(2)", "(2)(a)"]),
    ("32", [""]),
    ("33", [""]),
    ("34", ["(1)", "(2)", "(2)(a)", "(3)", "(3)(a)", "(4)", "(4)(a)", "(4)(b)", "(4)(a)#2", "(4)(b)#2"]),
    ("35", [""]),
    ("36", ["(1)", "(2)"]),
    ("37", ["(1)", "(2)"]),
    ("38", [""]),
    ("39", ["", "(a)"]),
    ("40", [""]),
    ("41", [""]),
    ("42", [""]),
    ("43", [""]),
    ("44", [""]),
    ("45", [""]),
    ("46", ["(1)", "(2)"]),
    ("47", [""]),
    ("48", [""]),
    ("49", [""]),
    ("50", ["(1)", "(2)"]),
    ("51", ["(1)", "(2)"])]


/-- State of Arunachal Pradesh Act, 1986: every section's subdivision paths. Source: India Code the-state-of-arunachal-pradesh-act-1986. -/
def index : ActIndex := {
  id := "state-of-arunachal-pradesh-act-1986", title := "State of Arunachal Pradesh Act, 1986",
  sections := s1}

theorem section_count : index.sections.length = 51 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.StateOfArunachalPradeshAct1986
