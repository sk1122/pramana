import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.HaryanaAndUttarPradeshAlterationOfBoundariesAct1979
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(a)#2", "(j)"]),
    ("3", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(4)", "(4)(a)"]),
    ("4", ["(1)", "(1)(a)", "(2)"]),
    ("5", ["", "(a)", "(b)"]),
    ("6", ["", "(a)", "(a)(i)", "(a)(ii)", "(b)", "(b)(i)", "(b)(ii)"]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(4)(a)", "(5)"]),
    ("9", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(4)(a)", "(5)"]),
    ("10", [""]),
    ("11", ["", "(a)", "(b)"]),
    ("12", ["(1)", "(2)"]),
    ("13", [""]),
    ("14", ["(1)", "(2)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(3)"]),
    ("20", ["", "(a)"]),
    ("21", ["", "(a)"]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", ["", "(a)"]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", [""]),
    ("31", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(a)(i)"]),
    ("32", ["(1)", "(2)", "(3)", "(4)"]),
    ("33", [""]),
    ("34", [""]),
    ("35", ["(1)", "(2)"]),
    ("36", ["(1)", "(2)", "(1)#2", "(2)#2", "(3)", "(3)(a)", "(3)(b)"])]


/-- Haryana and Uttar Pradesh Alteration of Boundaries Act, 1979: every section's subdivision paths. Source: India Code the-haryana-and-uttar-pradesh-alteration-of-boundaries-act-1979. -/
def index : ActIndex := {
  id := "haryana-and-uttar-pradesh-alteration-of-boundaries-act-1979", title := "Haryana and Uttar Pradesh Alteration of Boundaries Act, 1979",
  sections := s1}

theorem section_count : index.sections.length = 36 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.HaryanaAndUttarPradeshAlterationOfBoundariesAct1979
