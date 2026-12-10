import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RegionalRuralBanksAct1976
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(ca)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(i)(ii)", "(i)(i)", "(j)"]),
    ("3", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)"]),
    ("4", ["(1)", "(2)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(2A)", "(3)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(f)", "(1)(f)(i)", "(1)(f)(ii)", "(1)(f)(iii)", "(2)", "(3)"]),
    ("10", [""]),
    ("11", ["(1)", "(1)(a)", "(1A)", "(1A)(a)", "(1A)(a)#2", "(2)", "(3)", "(3)(a)", "(5)", "(6)"]),
    ("12", ["", "(a)"]),
    ("13", ["(1)", "(1)(a)", "(2)"]),
    ("14", ["(1)", "(2)", "(3)", "(4)", "(4)(i)"]),
    ("15", [""]),
    ("16", ["(1)", "(2)"]),
    ("17", ["(1)", "(2)", "(3)"]),
    ("18", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("19", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(d)"]),
    ("20", ["(1)", "(2)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("23A", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(4)"]),
    ("23B", ["(1)", "(2)", "(3)"]),
    ("23C", [""]),
    ("23D", [""]),
    ("24", ["(1)", "(2)"]),
    ("24A", [""]),
    ("25", ["(1)", "(2)", "(3)"]),
    ("26", [""]),
    ("27", ["(1)", "(2)", "(3)"]),
    ("28", ["(1)", "(2)"]),
    ("29", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(ba)", "(2)(c)", "(3)"]),
    ("30", ["(1)", "(2)"]),
    ("31", [""]),
    ("32", [""])]


/-- Regional Rural Banks Act, 1976: every section's subdivision paths. Source: India Code the-regional-rural-banks-act-1976. -/
def index : ActIndex := {
  id := "regional-rural-banks-act-1976", title := "Regional Rural Banks Act, 1976",
  sections := s1}

theorem section_count : index.sections.length = 37 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["11"] := by decide +kernel

end IndiaLaw.Corpus.A.RegionalRuralBanksAct1976
