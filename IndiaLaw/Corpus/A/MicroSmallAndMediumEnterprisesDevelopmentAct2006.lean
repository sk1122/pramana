import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MicroSmallAndMediumEnterprisesDevelopmentAct2006
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(b)(i)", "(a)#2", "(a)(ii)", "(c)", "(d)", "(da)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(n)(i)", "(n)(ii)", "(n)(iii)", "(o)", "(p)"]),
    ("3", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(f)", "(3)(g)", "(3)(h)", "(3)(i)", "(3)(j)", "(3)(k)", "(3)(l)", "(3)(m)", "(3)(n)", "(4)", "(5)", "(5)(a)", "(6)", "(7)", "(8)", "(9)"]),
    ("4", ["(1)", "(1)(a)", "(2)"]),
    ("5", ["", "(a)", "(b)"]),
    ("6", [""]),
    ("7", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(8)(a)", "(8)(b)", "(8)(c)", "(8)(d)", "(9)"]),
    ("8", ["(1)", "(2)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["(1)", "(2)", "(3)"]),
    ("15", [""]),
    ("15A", ["(1)", "(2)", "(3)"]),
    ("16", [""]),
    ("17", [""]),
    ("18", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("19", [""]),
    ("20", ["(1)", "(2)", "(3)"]),
    ("21", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("22", ["", "(i)", "(ii)", "(iii)", "(iv)"]),
    ("22A", ["(1)", "(2)"]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", ["(1)", "(2)"]),
    ("27", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("27A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("28", [""]),
    ("29", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(ba)", "(2)(c)", "(2)(d)", "(2)(da)", "(2)(db)", "(2)(dc)", "(2)(e)", "(2)(eb)", "(2)(f)", "(3)"]),
    ("30", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)"]),
    ("31", ["(1)", "(2)"]),
    ("32", ["(1)", "(2)", "(2)(a)", "(2)(f)", "(2)(k)"])]


/-- Micro Small and Medium Enterprises Development Act, 2006: every section's subdivision paths. Source: India Code the-micro-small-and-medium-enterprises-development-act-2006. -/
def index : ActIndex := {
  id := "micro-small-and-medium-enterprises-development-act-2006", title := "Micro Small and Medium Enterprises Development Act, 2006",
  sections := s1}

theorem section_count : index.sections.length = 35 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MicroSmallAndMediumEnterprisesDevelopmentAct2006
