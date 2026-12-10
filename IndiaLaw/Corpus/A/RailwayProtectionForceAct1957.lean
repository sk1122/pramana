import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RailwayProtectionForceAct1957
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(ba)", "(1)(bb)", "(1)(c)", "(1)(ca)", "(1)(cb)", "(1)(d)", "(1)(e)", "(1)(ea)", "(1)(f)", "(1)(fa)", "(1)(g)", "(2)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(2)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(2)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(1)(i)", "(1)(i)(a)", "(1)(i)(b)", "(1)(i)(c)", "(2)", "(3)"]),
    ("10", [""]),
    ("11", ["", "(a)", "(b)", "(c)"]),
    ("12", ["", "(i)"]),
    ("13", ["(1)", "(2)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)"]),
    ("15A", ["(1)", "(1)(a)", "(2)"]),
    ("16", [""]),
    ("16A", ["(1)", "(2)", "(3)"]),
    ("17", ["(1)", "(2)", "(3)", "(3)(i)", "(4)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", ["(1)", "(2)", "(3)"]),
    ("21", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(3)"]),
    ("22", ["(1)"]),
    ("28", ["(a)"])]


/-- Railway Protection Force Act, 1957: every section's subdivision paths. Source: India Code the-railway-protection-force-act-1957. -/
def index : ActIndex := {
  id := "railway-protection-force-act-1957", title := "Railway Protection Force Act, 1957",
  sections := s1}

theorem section_count : index.sections.length = 25 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RailwayProtectionForceAct1957
