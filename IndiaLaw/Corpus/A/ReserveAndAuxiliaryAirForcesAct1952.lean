import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ReserveAndAuxiliaryAirForcesAct1952
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("6", ["", "(a)"]),
    ("7", ["(1)", "(1)(a)", "(2)"]),
    ("9", [""]),
    ("10", ["", "(a)", "(b)"]),
    ("11", ["(1)", "(1)(a)", "(1)(a)(i)", "(2)"]),
    ("12", ["", "(a)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("18", ["(1)", "(2)"]),
    ("19", ["", "(a)", "(b)"]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)"]),
    ("25", ["", "(a)"]),
    ("26", [""]),
    ("27", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("28", [""]),
    ("29", ["(1)", "(2)", "(3)"]),
    ("30", ["(1)", "(2)"]),
    ("30A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("31", [""]),
    ("32", [""]),
    ("33", [""]),
    ("34", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(ma)", "(2)(mb)", "(2)(n)", "(2)(o)", "(2)(p)", "(4)"])]


/-- Reserve and Auxiliary Air Forces Act, 1952: every section's subdivision paths. Source: India Code the-reserve-and-auxiliary-air-forces-act-1952. -/
def index : ActIndex := {
  id := "reserve-and-auxiliary-air-forces-act-1952", title := "Reserve and Auxiliary Air Forces Act, 1952",
  sections := s1}

theorem section_count : index.sections.length = 34 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["34"] := by decide +kernel

end IndiaLaw.Corpus.A.ReserveAndAuxiliaryAirForcesAct1952
