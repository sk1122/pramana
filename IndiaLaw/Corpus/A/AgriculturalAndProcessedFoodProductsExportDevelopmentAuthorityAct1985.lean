import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AgriculturalAndProcessedFoodProductsExportDevelopmentAuthorityAct1985
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(d)", "(4)(e)", "(4)(e)(i)", "(4)(e)(ii)", "(4)(e)(iii)", "(4)(e)(iv)", "(4)(e)(v)", "(4)(e)(vi)", "(4)(e)(vii)", "(4)(e)(viii)", "(4)(f)", "(4)(g)", "(4)(g)(i)", "(4)(g)(ii)", "(4)(g)(iii)", "(4)(g)(iv)", "(4)(g)(v)", "(4)(g)(vi)", "(4)(h)", "(4)(i)", "(4)(i)(ii)", "(4)(i)(iii)", "(4)(i)(iv)", "(4)(i)(i)", "(5)", "(6)", "(7)", "(7)(a)", "(8)"]),
    ("5", ["(1)", "(2)", "(3)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(3)", "(4)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)"]),
    ("10A", [""]),
    ("11", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)", "(3)(a)"]),
    ("12", ["(1)", "(2)"]),
    ("13", [""]),
    ("14", ["(1)", "(2)"]),
    ("15", [""]),
    ("16", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("17", [""]),
    ("18", ["(1)", "(2)", "(3)", "(4)"]),
    ("19", ["(1)", "(2)", "(3)"]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(3)"]),
    ("22", ["", "(i)", "(i)(a)", "(i)(b)", "(ii)"]),
    ("23", [""]),
    ("24", ["", "(a)", "(b)"]),
    ("25", ["(1)", "(2)", "(2)(a)"]),
    ("25A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("26", [""]),
    ("26A", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", ["(1)", "(2)"]),
    ("31", [""]),
    ("32", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(ha)", "(2)(ha)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(ma)", "(2)(mb)", "(2)(n)"]),
    ("33", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("34", [""]),
    ("35", ["", "(i)", "(ii)", "(iii)", "(iv)"])]


/-- Agricultural and Processed Food Products Export Development Authority Act, 1985: every section's subdivision paths. Source: India Code the-agricultural-and-processed-food-products-export-development-authority-act-1985. -/
def index : ActIndex := {
  id := "agricultural-and-processed-food-products-export-development-authority-act-1985", title := "Agricultural and Processed Food Products Export Development Authority Act, 1985",
  sections := s1}

theorem section_count : index.sections.length = 38 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AgriculturalAndProcessedFoodProductsExportDevelopmentAuthorityAct1985
