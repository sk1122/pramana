import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.LandPortsAuthorityOfIndiaAct2010
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)"]),
    ("3", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(4)", "(5)"]),
    ("4", ["", "(a)"]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)"]),
    ("6", ["", "(a)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["", "(a)"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(2)(o)", "(2)(p)", "(3)", "(4)", "(4)(a)"]),
    ("12", ["(1)", "(2)", "(3)", "(4)"]),
    ("13", ["(1)", "(2)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", ["(1)", "(2)", "(3)"]),
    ("19", ["", "(a)", "(b)", "(c)"]),
    ("20", ["", "(a)", "(b)"]),
    ("21", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)"]),
    ("22", ["(1)", "(2)"]),
    ("23", [""]),
    ("24", ["(1)", "(2)", "(3)"]),
    ("25", ["(1)", "(2)", "(3)", "(4)"]),
    ("26", ["(1)", "(2)"]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", [""]),
    ("31", [""]),
    ("32", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)", "(3)(a)", "(4)"]),
    ("33", ["(1)", "(2)", "(3)"]),
    ("34", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"]),
    ("35", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"]),
    ("36", [""]),
    ("37", ["(1)", "(2)"])]


/-- Land Ports Authority of India Act, 2010: every section's subdivision paths. Source: India Code the-land-ports-authority-of-india-act-2010. -/
def index : ActIndex := {
  id := "land-ports-authority-of-india-act-2010", title := "Land Ports Authority of India Act, 2010",
  sections := s1}

theorem section_count : index.sections.length = 37 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.LandPortsAuthorityOfIndiaAct2010
