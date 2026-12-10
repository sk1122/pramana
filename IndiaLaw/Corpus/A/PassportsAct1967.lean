import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PassportsAct1967
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("3", ["", "(a)", "(b)"]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("5", ["(1)", "(1A)", "(1A)(i)", "(1B)", "(2)", "(2)(a)", "(3)"]),
    ("6", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)"]),
    ("7", ["", "(a)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(d)", "(3)(e)", "(3)(f)", "(3)(g)", "(3)(h)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)"]),
    ("10A", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)"]),
    ("10B", [""]),
    ("11", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("12", ["(1)", "(1)(a)", "(1A)", "(1A)(a)", "(2)", "(3)", "(4)"]),
    ("13", ["(1)", "(2)"]),
    ("14", ["(1)", "(2)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["", "(a)"]),
    ("20", [""]),
    ("21", ["", "(a)"]),
    ("22", ["", "(a)"]),
    ("23", [""]),
    ("24", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(ee)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(3)"]),
    ("25", [""]),
    ("26", [""]),
    ("27", ["(1)", "(2)"])]


/-- Passports Act, 1967: every section's subdivision paths. Source: India Code the-passports-act-1967. -/
def index : ActIndex := {
  id := "passports-act-1967", title := "Passports Act, 1967",
  sections := s1}

theorem section_count : index.sections.length = 29 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PassportsAct1967
