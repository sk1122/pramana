import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalCommissionForWomenAct1990
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(c)(i)"]),
    ("4", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(4)", "(5)"]),
    ("5", ["(1)", "(2)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(f)(i)", "(1)(f)(ii)", "(1)(f)(iii)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(n)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(d)", "(4)(e)"]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)", "(3)", "(4)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(3)"])]


/-- National Commission for Women Act, 1990: every section's subdivision paths. Source: India Code the-national-commission-for-women-act-1990. -/
def index : ActIndex := {
  id := "national-commission-for-women-act-1990", title := "National Commission for Women Act, 1990",
  sections := s1}

theorem section_count : index.sections.length = 17 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NationalCommissionForWomenAct1990
