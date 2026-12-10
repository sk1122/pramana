import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.WorksOfDefenceAct1903
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(i)(i)", "(i)(ii)", "(i)(iii)"]),
    ("2A", [""]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(2)(a)", "(4)"]),
    ("7", ["", "(a)", "(a)(i)", "(a)(ii)", "(a)(iii)", "(a)(i)#2"]),
    ("8", [""]),
    ("9", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["", "(a)", "(b)"]),
    ("13", ["(1)", "(2)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("19", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("20", ["", "(a)", "(b)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)"]),
    ("24", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("25", ["(1)", "(2)", "(3)"]),
    ("26", [""]),
    ("27", ["(1)", "(2)"]),
    ("28", [""]),
    ("29", [""]),
    ("30", [""]),
    ("31", ["(1)", "(2)", "(3)", "(4)"]),
    ("32", ["(1)", "(1)(a)", "(1)(a)(i)", "(2)", "(2)(a)", "(2)(b)"]),
    ("33", [""]),
    ("34", [""]),
    ("35", ["(1)", "(2)", "(3)"]),
    ("36", ["(1)", "(1)(a)", "(2)"]),
    ("36A", [""]),
    ("36B", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("37", [""]),
    ("38", ["(1)", "(2)", "(3)"]),
    ("39", ["(1)", "(2)", "(3)", "(4)"]),
    ("40", [""]),
    ("41", [""]),
    ("42", [""]),
    ("43", [""]),
    ("44", ["(1)", "(2)", "(3)"])]


/-- Works of Defence Act, 1903: every section's subdivision paths. Source: India Code the-works-of-defence-act-1903. -/
def index : ActIndex := {
  id := "works-of-defence-act-1903", title := "Works of Defence Act, 1903",
  sections := s1}

theorem section_count : index.sections.length = 47 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["6"] := by decide +kernel

end IndiaLaw.Corpus.A.WorksOfDefenceAct1903
