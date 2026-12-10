import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalCommissionForMinoritiesAct1992
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(4)", "(5)"]),
    ("5", ["(1)", "(2)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(d)", "(4)(e)"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(2)", "(3)"]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)"]),
    ("16", ["(1)", "(2)"])]


/-- National Commission for Minorities Act, 1992: every section's subdivision paths. Source: India Code the-national-commission-for-minorities-act-1992. -/
def index : ActIndex := {
  id := "national-commission-for-minorities-act-1992", title := "National Commission for Minorities Act, 1992",
  sections := s1}

theorem section_count : index.sections.length = 16 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NationalCommissionForMinoritiesAct1992
