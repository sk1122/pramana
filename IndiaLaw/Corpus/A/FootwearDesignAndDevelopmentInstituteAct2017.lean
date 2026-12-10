import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.FootwearDesignAndDevelopmentInstituteAct2017
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)", "(p)", "(q)", "(r)"]),
    ("4", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(f)", "(3)(g)", "(4)", "(5)", "(6)", "(7)"]),
    ("5", [""]),
    ("6", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("7", ["", "(i)", "(ii)", "(iii)", "(iv)", "(v)", "(vi)", "(vii)", "(viii)", "(ix)", "(x)", "(xi)", "(xii)", "(xiii)", "(xiv)", "(xv)"]),
    ("8", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)"]),
    ("9", ["(1)", "(2)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["", "(a)", "(b)"]),
    ("13", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("14", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"]),
    ("15", ["(1)", "(2)", "(3)"]),
    ("16", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("17", ["(1)", "(2)", "(3)", "(4)"]),
    ("18", ["(1)", "(2)"]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("22", ["", "(a)"]),
    ("23", ["(1)", "(2)", "(3)", "(4)"]),
    ("24", ["(1)", "(2)"]),
    ("25", ["", "(a)"]),
    ("26", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)"]),
    ("27", ["(1)", "(2)", "(3)", "(4)"]),
    ("28", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)"]),
    ("29", ["(1)", "(2)", "(3)"]),
    ("30", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("31", ["", "(a)"]),
    ("32", ["", "(a)"]),
    ("33", [""]),
    ("34", [""]),
    ("35", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("36", [""]),
    ("37", ["", "(a)", "(b)"]),
    ("38", ["(1)", "(2)", "(3)"]),
    ("39", ["(1)", "(2)", "(2)(i)", "(2)(ii)"])]


/-- Footwear Design and Development Institute Act, 2017: every section's subdivision paths. Source: India Code the-footwear-design-and-development-institute-act-2017. -/
def index : ActIndex := {
  id := "footwear-design-and-development-institute-act-2017", title := "Footwear Design and Development Institute Act, 2017",
  sections := s1}

theorem section_count : index.sections.length = 39 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.FootwearDesignAndDevelopmentInstituteAct2017
