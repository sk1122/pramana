import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DelhiMotorVehiclesTaxationAct1962
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(1)(b)(i)", "(1)(b)(ii)", "(2)"]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(3)", "(4)"]),
    ("5", ["(1)", "(1)(a)", "(2)"]),
    ("6", ["(1)", "(2)", "(3)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(1)", "(2)"]),
    ("10", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(3)"]),
    ("11", [""]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(1)(i)", "(1)(ii)", "(2)", "(3)"]),
    ("14", ["", "(i)", "(ii)", "(iii)"]),
    ("15", ["", "(i)"]),
    ("16", ["(1)", "(2)", "(3)"]),
    ("17", ["", "(a)"]),
    ("18", ["", "(a)", "(a)(i)"]),
    ("19", [""]),
    ("20", ["", "(i)", "(ii)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(3)"]),
    ("24", ["(1)", "(2)", "(2)(a)", "(2)(d)", "(3)", "(3)(i)"]),
    ("25", ["", "(a)", "(a)#2", "(a)#3", "(a)#4"])]


/-- Delhi Motor Vehicles Taxation Act, 1962: every section's subdivision paths. Source: India Code the-delhi-motor-vehicles-taxation-act-1962. -/
def index : ActIndex := {
  id := "delhi-motor-vehicles-taxation-act-1962", title := "Delhi Motor Vehicles Taxation Act, 1962",
  sections := s1}

theorem section_count : index.sections.length = 25 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DelhiMotorVehiclesTaxationAct1962
