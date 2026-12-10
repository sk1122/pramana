import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NotariesAct1952
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(b)", "(c)", "(d)", "(f)", "(g)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("5", ["(1)", "(1)(a)", "(2)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(ha)", "(1)(hb)", "(1)(hb)(i)", "(2)"]),
    ("9", ["(1)", "(2)"]),
    ("10", ["", "(a)"]),
    ("11", [""]),
    ("12", ["", "(a)"]),
    ("13", ["(1)", "(2)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(3)"])]


/-- Notaries Act, 1952: every section's subdivision paths. Source: India Code the-notaries-act-1952. -/
def index : ActIndex := {
  id := "notaries-act-1952", title := "Notaries Act, 1952",
  sections := s1}

theorem section_count : index.sections.length = 15 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NotariesAct1952
