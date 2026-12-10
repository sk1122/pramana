import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AndhraPradeshAndMadrasAlterationOfBoundariesAct1959
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(f)(i)", "(g)", "(h)"]),
    ("3", ["", "(a)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)"]),
    ("5", ["(1)", "(2)", "(3)", "(3)(a)"]),
    ("6", ["", "(a)", "(a)(i)"]),
    ("7", [""]),
    ("8", ["", "(a)"]),
    ("9", ["(1)", "(2)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(3)", "(4)"]),
    ("16", ["(1)", "(2)"]),
    ("17", [""]),
    ("18", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(4)(a)", "(5)"]),
    ("19", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(4)(a)", "(5)"]),
    ("20", [""]),
    ("21", ["", "(a)", "(b)"]),
    ("22", ["(1)", "(2)"]),
    ("23", [""]),
    ("24", [""]),
    ("25", ["(1)", "(2)"]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", [""]),
    ("31", [""]),
    ("32", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(3)"]),
    ("33", ["", "(a)"]),
    ("34", ["", "(a)"]),
    ("35", [""]),
    ("36", [""]),
    ("37", [""]),
    ("38", ["(1)", "(2)"]),
    ("39", [""]),
    ("40", ["(1)", "(2)", "(3)", "(4)"]),
    ("41", ["(1)", "(2)", "(3)", "(3)(a)", "(4)"]),
    ("42", [""]),
    ("43", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("44", [""]),
    ("45", [""]),
    ("46", [""]),
    ("47", [""]),
    ("48", [""]),
    ("49", [""]),
    ("50", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(a)(i)"]),
    ("51", [""]),
    ("52", [""]),
    ("53", [""]),
    ("54", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(b)", "(2)(b)(i)", "(2)(a)#2", "(2)(c)", "(2)(a)#3", "(2)(b)#2", "(2)(c)#2", "(2)(d)", "(2)(a)#4", "(2)(b)#3", "(2)(c)#3", "(2)(d)#2", "(2)(f)", "(2)(g)", "(2)(a)#5", "(2)(b)#4", "(2)(c)#4", "(2)(c)(i)"])]


/-- Andhra Pradesh and Madras Alteration of Boundaries Act, 1959: every section's subdivision paths. Source: India Code the-andhra-pradesh-and-madras-alteration-of-boundaries-act-1959. -/
def index : ActIndex := {
  id := "andhra-pradesh-and-madras-alteration-of-boundaries-act-1959", title := "Andhra Pradesh and Madras Alteration of Boundaries Act, 1959",
  sections := s1}

theorem section_count : index.sections.length = 54 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AndhraPradeshAndMadrasAlterationOfBoundariesAct1959
