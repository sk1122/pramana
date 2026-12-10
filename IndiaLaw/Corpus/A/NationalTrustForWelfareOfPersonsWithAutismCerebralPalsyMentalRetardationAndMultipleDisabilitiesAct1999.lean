import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalTrustForWelfareOfPersonsWithAutismCerebralPalsyMentalRetardationAndMultipleDisabilitiesAct1999
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)", "(p)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(d)", "(4)(e)", "(5)"]),
    ("4", ["(1)", "(1A)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["", "(a)"]),
    ("7", ["", "(a)"]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", [""]),
    ("10", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("11", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(a)(ii)", "(2)(a)(iii)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)", "(3)(a)", "(3)(b)"]),
    ("12", ["(1)", "(2)", "(3)", "(4)"]),
    ("13", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)"]),
    ("14", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(4)", "(5)"]),
    ("15", [""]),
    ("16", ["(1)", "(2)"]),
    ("17", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("18", ["(1)", "(2)", "(3)"]),
    ("19", [""]),
    ("20", ["(1)", "(2)", "(3)"]),
    ("21", [""]),
    ("22", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("23", [""]),
    ("24", ["(1)", "(2)", "(3)", "(4)"]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", ["(1)", "(2)"]),
    ("29", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(4)", "(4)(a)"]),
    ("30", [""]),
    ("31", [""]),
    ("32", [""]),
    ("33", [""]),
    ("34", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)"]),
    ("35", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)"]),
    ("36", [""])]


/-- National Trust for Welfare of Persons With Autism Cerebral Palsy Mental Retardation and Multiple Disabilities Act, 1999: every section's subdivision paths. Source: India Code the-national-trust-for-welfare-of-persons-with-autism-cerebral-palsy-mental-retardation-and-multiple-disabilities-act-1999. -/
def index : ActIndex := {
  id := "national-trust-for-welfare-of-persons-with-autism-cerebral-palsy-mental-retardation-and-multiple-disabilities-act-1999", title := "National Trust for Welfare of Persons With Autism Cerebral Palsy Mental Retardation and Multiple Disabilities Act, 1999",
  sections := s1}

theorem section_count : index.sections.length = 36 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NationalTrustForWelfareOfPersonsWithAutismCerebralPalsyMentalRetardationAndMultipleDisabilitiesAct1999
