import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MarineProductsExportDevelopmentAuthorityAct1972
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(j)(i)", "(k)", "(l)"]),
    ("4", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(d)(i)", "(3)(e)", "(3)(e)(i)", "(3)(e)(ii)", "(3)(e)(iii)", "(3)(e)(iv)", "(3)(e)(v)", "(4)", "(5)", "(6)"]),
    ("5", ["", "(a)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(3)"]),
    ("10", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("11", ["(1)", "(2)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("18", [""]),
    ("19", ["(1)", "(2)", "(3)", "(4)"]),
    ("20", ["(1)", "(2)", "(3)"]),
    ("21", [""]),
    ("22", ["(1)", "(2)", "(3)"]),
    ("23", [""]),
    ("25", [""]),
    ("25A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("25B", [""]),
    ("26", ["(1)", "(2)", "(2)(a)"]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", [""]),
    ("31", ["(1)", "(2)"]),
    ("32", [""]),
    ("33", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(2)(o)", "(2)(p)", "(2)(q)", "(2)(qa)", "(2)(qb)", "(2)(r)", "(3)"]),
    ("34", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(3)", "(4)", "(5)"])]


/-- Marine Products Export Development Authority Act, 1972: every section's subdivision paths. Source: India Code the-marine-products-export-development-authority-act-1972. -/
def index : ActIndex := {
  id := "marine-products-export-development-authority-act-1972", title := "Marine Products Export Development Authority Act, 1972",
  sections := s1}

theorem section_count : index.sections.length = 35 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MarineProductsExportDevelopmentAuthorityAct1972
