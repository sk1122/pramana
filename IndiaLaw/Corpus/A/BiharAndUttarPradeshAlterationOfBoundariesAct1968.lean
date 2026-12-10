import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BiharAndUttarPradeshAlterationOfBoundariesAct1968
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(i)(i)", "(j)"]),
    ("3", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(a)(i)#2", "(2)", "(2)(a)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(4)", "(4)(a)", "(4)(b)", "(5)"]),
    ("4", ["", "(a)", "(b)"]),
    ("5", ["", "(a)", "(a)(i)", "(a)(ii)", "(b)", "(b)(i)", "(b)(ii)"]),
    ("6", ["(1)", "(2)", "(3)"]),
    ("7", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(4)(a)", "(5)"]),
    ("8", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(4)(a)", "(5)"]),
    ("9", [""]),
    ("10", ["", "(a)", "(b)"]),
    ("11", ["(1)", "(2)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(3)"]),
    ("19", ["", "(a)"]),
    ("20", ["", "(a)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", ["", "(a)"]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(a)(i)"]),
    ("31", [""]),
    ("32", ["(1)", "(2)", "(3)", "(4)"]),
    ("33", [""]),
    ("34", [""]),
    ("35", [""]),
    ("36", ["(1)", "(2)"])]


/-- Bihar and Uttar Pradesh Alteration of Boundaries Act, 1968: every section's subdivision paths. Source: India Code the-bihar-and-uttar-pradesh-alteration-of-boundaries-act-1968. -/
def index : ActIndex := {
  id := "bihar-and-uttar-pradesh-alteration-of-boundaries-act-1968", title := "Bihar and Uttar Pradesh Alteration of Boundaries Act, 1968",
  sections := s1}

theorem section_count : index.sections.length = 36 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BiharAndUttarPradeshAlterationOfBoundariesAct1968
