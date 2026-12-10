import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CoinageAct2011
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)"]),
    ("3", ["", "(a)", "(b)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(2)(a)", "(2)(b)"]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", [""]),
    ("9", ["(1)", "(1)(a)", "(2)", "(3)", "(3)(a)", "(3)(b)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(1)(i)", "(1)(i)(a)", "(1)(i)#2", "(1)(ii)", "(1)(iii)", "(2)", "(3)", "(3)(i)", "(3)(ii)", "(3)(iii)"]),
    ("13", [""]),
    ("14", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("15", ["(1)", "(2)"]),
    ("16", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(a)(ii)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", [""]),
    ("20", ["", "(i)", "(ii)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", ["(1)", "(2)"]),
    ("24", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"]),
    ("25", [""]),
    ("26", [""]),
    ("27", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)"]),
    ("28", ["", "(a)", "(a)(i)", "(a)(ii)", "(a)(iii)"])]


/-- Coinage Act, 2011: every section's subdivision paths. Source: India Code the-coinage-act-2011. -/
def index : ActIndex := {
  id := "coinage-act-2011", title := "Coinage Act, 2011",
  sections := s1}

theorem section_count : index.sections.length = 28 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CoinageAct2011
