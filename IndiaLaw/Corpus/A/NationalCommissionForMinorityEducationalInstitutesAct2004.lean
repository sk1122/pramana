import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalCommissionForMinorityEducationalInstitutesAct2004
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(aa)", "(aa)(i)", "(c)", "(ca)", "(d)", "(da)", "(e)", "(f)", "(g)", "(h)", "(i)", "(k)", "(l)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(1)(a)", "(2)", "(2)(a)"]),
    ("5", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(4)", "(5)"]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", ["(1)", "(2)", "(2)(a)", "(3)", "(3)(a)", "(4)", "(4)(a)", "(4)(b)"]),
    ("10A", ["(1)", "(2)"]),
    ("11", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("12", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)"]),
    ("12A", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("12B", ["(1)", "(2)", "(3)", "(4)"]),
    ("12C", ["", "(a)", "(b)"]),
    ("12D", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(4)", "(5)"]),
    ("12E", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)"]),
    ("12F", [""]),
    ("13", [""]),
    ("14", ["(1)", "(2)"]),
    ("15", ["(1)", "(2)", "(3)"]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", [""]),
    ("20", ["(1)", "(2)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", ["(1)", "(2)", "(2)(a)", "(2)(aa)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)"]),
    ("25", ["(1)", "(2)"]),
    ("26", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)"])]


/-- National Commission for Minority Educational Institutes Act, 2004: every section's subdivision paths. Source: India Code the-national-commission-for-minority-educational-institutes-act-2004. -/
def index : ActIndex := {
  id := "national-commission-for-minority-educational-institutes-act-2004", title := "National Commission for Minority Educational Institutes Act, 2004",
  sections := s1}

theorem section_count : index.sections.length = 33 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NationalCommissionForMinorityEducationalInstitutesAct2004
