import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.OilIndustryDevelopmentAct1974
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)"]),
    ("3", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(4)", "(5)", "(6)", "(7)", "(7)(a)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("6", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(f)", "(3)(g)", "(4)", "(5)", "(6)"]),
    ("7", ["(1)", "(1)(a)", "(2)"]),
    ("8", ["", "(a)"]),
    ("9", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)", "(9)(a)", "(10)", "(11)", "(12)", "(13)", "(14)"]),
    ("10", [""]),
    ("11", ["", "(a)", "(b)", "(c)"]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(2)"]),
    ("14", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("15", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("16", [""]),
    ("17", [""]),
    ("18", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(f)"]),
    ("19", [""]),
    ("20", ["(1)", "(2)", "(3)", "(4)"]),
    ("21", ["", "(a)", "(b)"]),
    ("22", [""]),
    ("23", ["", "(a)"]),
    ("23A", [""]),
    ("24", [""]),
    ("24A", ["(1)", "(2)"]),
    ("25", ["", "(2)", "(2)(a)"]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("30", [""]),
    ("31", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(2)(o)", "(2)(oa)", "(2)(p)", "(2)(q)", "(2)(r)", "(2)(s)", "(3)"])]


/-- Oil Industry Development Act, 1974: every section's subdivision paths. Source: India Code the-oil-industry-development-act-1974. -/
def index : ActIndex := {
  id := "oil-industry-development-act-1974", title := "Oil Industry Development Act, 1974",
  sections := s1}

theorem section_count : index.sections.length = 33 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["25"] := by decide +kernel

end IndiaLaw.Corpus.A.OilIndustryDevelopmentAct1974
