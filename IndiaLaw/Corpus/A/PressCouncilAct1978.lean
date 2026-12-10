import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PressCouncilAct1978
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(4)", "(5)", "(6)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["(1)", "(2)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)"]),
    ("14", ["(1)", "(2)", "(3)", "(4)"]),
    ("15", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)", "(3)", "(4)"]),
    ("16", ["(1)", "(2)"]),
    ("17", [""]),
    ("18", ["(1)", "(2)", "(3)"]),
    ("19", [""]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", ["(1)", "(2)"]),
    ("24", [""]),
    ("25", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(3)"]),
    ("26", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)", "(2)(a)"])]


/-- Press Council Act, 1978: every section's subdivision paths. Source: India Code the-press-council-act-1978. -/
def index : ActIndex := {
  id := "press-council-act-1978", title := "Press Council Act, 1978",
  sections := s1}

theorem section_count : index.sections.length = 26 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PressCouncilAct1978
