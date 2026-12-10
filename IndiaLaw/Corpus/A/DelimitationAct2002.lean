import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DelimitationAct2002
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("3", ["", "(a)", "(b)", "(b)(i)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)", "(3)", "(3)(a)", "(4)", "(5)", "(5)(a)", "(6)"]),
    ("6", [""]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("8", ["", "(a)"]),
    ("9", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(c)(i)"]),
    ("10", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("10A", ["(1)", "(2)"]),
    ("10B", [""]),
    ("11", ["(1)", "(1)(a)", "(2)"]),
    ("12", [""])]


/-- Delimitation Act, 2002: every section's subdivision paths. Source: India Code the-delimitation-act-2002. -/
def index : ActIndex := {
  id := "delimitation-act-2002", title := "Delimitation Act, 2002",
  sections := s1}

theorem section_count : index.sections.length = 14 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DelimitationAct2002
