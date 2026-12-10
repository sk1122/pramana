import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.NationalInstituteOfFashionTechnologyAct2006
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)"]),
    ("3", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(f)", "(3)(g)", "(4)", "(5)", "(6)", "(7)"]),
    ("5", ["", "(a)", "(b)"]),
    ("6", ["", "(i)", "(ii)", "(iii)", "(iv)", "(v)", "(vi)", "(vii)", "(viii)", "(ix)", "(x)", "(xi)", "(xii)", "(xiii)", "(xiv)", "(xv)", "(xvi)"]),
    ("7", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)"]),
    ("8", ["(1)", "(2)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["", "(a)", "(b)"]),
    ("12", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("13", [""]),
    ("14", ["(1)", "(2)"]),
    ("15", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("16", ["(1)", "(2)", "(3)", "(4)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("20", ["", "(a)"]),
    ("21", ["(1)", "(2)", "(3)", "(4)"]),
    ("22", ["(1)", "(2)"]),
    ("23", ["", "(a)"]),
    ("24", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)"]),
    ("25", ["(1)", "(2)", "(3)", "(4)"]),
    ("26", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)"]),
    ("27", ["(1)", "(2)", "(3)"]),
    ("28", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("29", ["", "(a)"]),
    ("30", ["", "(a)"]),
    ("31", [""]),
    ("32", ["(1)", "(2)"]),
    ("33", ["", "(a)"]),
    ("34", ["(1)", "(2)", "(3)"])]


/-- National Institute of Fashion Technology Act, 2006: every section's subdivision paths. Source: India Code the-national-institute-of-fashion-technology-act-2006. -/
def index : ActIndex := {
  id := "national-institute-of-fashion-technology-act-2006", title := "National Institute of Fashion Technology Act, 2006",
  sections := s1}

theorem section_count : index.sections.length = 33 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.NationalInstituteOfFashionTechnologyAct2006
