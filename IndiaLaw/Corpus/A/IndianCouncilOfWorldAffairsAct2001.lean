import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndianCouncilOfWorldAffairsAct2001
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)"]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(3)", "(4)", "(4)(a)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(5)", "(6)", "(7)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("14", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("15", ["(1)", "(1A)", "(1B)", "(1C)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("16", [""]),
    ("17", [""]),
    ("18", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)"]),
    ("19", [""]),
    ("20", ["(1)", "(2)", "(3)", "(4)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", ["", "(a)"]),
    ("23A", [""]),
    ("24", [""]),
    ("25", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)"]),
    ("26", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(3)"]),
    ("27", [""]),
    ("28", ["(1)", "(2)"]),
    ("28A", ["(1)", "(2)"]),
    ("29", ["(1)", "(2)"])]


/-- Indian Council of World Affairs Act, 2001: every section's subdivision paths. Source: India Code the-indian-council-of-world-affairs-act-2001. -/
def index : ActIndex := {
  id := "indian-council-of-world-affairs-act-2001", title := "Indian Council of World Affairs Act, 2001",
  sections := s1}

theorem section_count : index.sections.length = 31 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.IndianCouncilOfWorldAffairsAct2001
