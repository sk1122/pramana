import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.FactoringRegulationAct2011
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(d)(i)", "(d)(ii)", "(d)(iii)", "(d)(iv)", "(d)(v)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(j)(i)", "(j)(ii)", "(j)(i)#2", "(k)", "(l)", "(m)", "(n)", "(o)", "(o)(i)", "(o)(ii)", "(o)(iii)", "(o)(iv)", "(o)(v)", "(p)", "(pa)", "(q)", "(r)", "(s)", "(sa)", "(t)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(3)"]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["", "(a)", "(b)"]),
    ("13", [""]),
    ("14", ["(1)", "(2)"]),
    ("15", ["(1)", "(2)", "(2)(a)"]),
    ("16", ["", "(a)", "(b)"]),
    ("17", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("18", [""]),
    ("19", ["(1)", "(1A)", "(2)", "(3)", "(4)"]),
    ("20", ["(1)", "(2)", "(3)"]),
    ("21", [""]),
    ("22", ["(1)", "(2)", "(3)", "(4)"]),
    ("23", [""]),
    ("24", ["(1)", "(2)"]),
    ("25", ["(1)", "(2)"]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", ["(1)", "(2)"]),
    ("31", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(2)"]),
    ("31A", ["(1)", "(2)", "(2)(b)", "(2)(c)", "(3)"]),
    ("32", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("33", [""]),
    ("34", ["(1)", "(2)"]),
    ("35", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)"])]


/-- Factoring Regulation Act, 2011: every section's subdivision paths. Source: India Code the-factoring-regulation-act-2011. -/
def index : ActIndex := {
  id := "factoring-regulation-act-2011", title := "Factoring Regulation Act, 2011",
  sections := s1}

theorem section_count : index.sections.length = 36 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.FactoringRegulationAct2011
