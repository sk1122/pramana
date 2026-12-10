import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndianMuseumAct1910
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(2)", "(3)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["", "(a)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", ["", "(a)", "(b)", "(c)"]),
    ("8", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(3)"]),
    ("9", ["(1)", "(2)"]),
    ("10", [""]),
    ("10A", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("11", ["(1)", "(2)"]),
    ("12", [""]),
    ("12A", ["(1)", "(2)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("15A", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)"]),
    ("16", ["", "(a)"])]


/-- Indian Museum Act, 1910: every section's subdivision paths. Source: India Code the-indian-museum-act-1910. -/
def index : ActIndex := {
  id := "indian-museum-act-1910", title := "Indian Museum Act, 1910",
  sections := s1}

theorem section_count : index.sections.length = 19 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.IndianMuseumAct1910
