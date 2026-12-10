import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CarriageByRoadAct2007
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(e)(i)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(7)(a)", "(7)(b)", "(7)(c)", "(7)(d)", "(8)"]),
    ("5", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("6", ["(1)", "(2)", "(3)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("10", ["(1)", "(2)"]),
    ("11", [""]),
    ("12", ["(1)", "(2)", "(3)"]),
    ("13", ["(1)", "(2)", "(3)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(2)(a)", "(3)", "(4)"]),
    ("16", [""]),
    ("17", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("18", ["(1)", "(2)", "(3)", "(3)(a)"]),
    ("19", ["(1)", "(2)"]),
    ("20", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(3)"]),
    ("21", ["(1)", "(2)"]),
    ("22", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(a)(i)"])]


/-- Carriage by Road Act, 2007: every section's subdivision paths. Source: India Code the-carriage-by-road-act-2007. -/
def index : ActIndex := {
  id := "carriage-by-road-act-2007", title := "Carriage by Road Act, 2007",
  sections := s1}

theorem section_count : index.sections.length = 22 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CarriageByRoadAct2007
