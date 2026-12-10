import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CoirIndustryAct1953
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)"]),
    ("4", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(f)", "(3)(g)", "(4)", "(5)"]),
    ("5", ["", "(a)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(2)(i)", "(3)", "(4)", "(5)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(ff)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(3)"]),
    ("11", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)"]),
    ("14", [""]),
    ("14A", [""]),
    ("15", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(3)", "(4)"]),
    ("18", ["(1)", "(2)", "(3)"]),
    ("19", ["(1)", "(2)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", ["(1)", "(2)"]),
    ("26", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(3)"]),
    ("27", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(2)", "(3)", "(4)"])]


/-- Coir Industry Act, 1953: every section's subdivision paths. Source: India Code the-coir-industry-act-1953. -/
def index : ActIndex := {
  id := "coir-industry-act-1953", title := "Coir Industry Act, 1953",
  sections := s1}

theorem section_count : index.sections.length = 27 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CoirIndustryAct1953
