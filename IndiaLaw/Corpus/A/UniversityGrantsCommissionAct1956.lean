import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(1)(i)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(b)(i)", "(3)(b)(ii)", "(4)", "(5)"]),
    ("6", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(c)(i)", "(2)", "(3)", "(4)", "(5)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(1)", "(2)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["", "(a)", "(b)", "(c)", "(cc)", "(cc)(i)", "(ccc)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)"]),
    ("12A", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)", "(3)(a)", "(3)(b)", "(4)", "(5)", "(6)", "(7)"]),
    ("13", ["(1)", "(2)", "(3)", "(4)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["(1)", "(2)", "(3)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["(1)", "(2)", "(3)", "(4)"]),
    ("20", ["(1)", "(2)"]),
    ("21", [""]),
    ("22", ["(1)", "(2)", "(3)"]),
    ("23", [""]),
    ("24", [""]),
    ("25", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(3)"]),
    ("26", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(2)", "(3)"]),
    ("27", ["(1)", "(2)"]),
    ("28", [""])]


/-- University Grants Commission Act, 1956: every section's subdivision paths. Source: India Code the-university-grants-commission-act-1956. -/
def index : ActIndex := {
  id := "university-grants-commission-act-1956", title := "University Grants Commission Act, 1956",
  sections := s1}

theorem section_count : index.sections.length = 29 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.UniversityGrantsCommissionAct1956
