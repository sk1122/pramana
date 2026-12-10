import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndianInstituteOfPetroleumAndEnergyAct2017
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)"]),
    ("4", [""]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(2)", "(3)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("7", [""]),
    ("8", ["", "(a)", "(b)"]),
    ("9", ["", "(i)", "(ii)", "(iii)", "(iv)", "(v)", "(vi)", "(vii)", "(viii)", "(ix)", "(x)", "(xi)", "(xii)", "(xiii)", "(xiv)", "(xv)", "(xvi)", "(xvii)", "(xix)", "(xix)(xx)", "(xix)(xxi)", "(xix)(xxii)", "(xix)(xxiv)", "(xix)(xxv)"]),
    ("10", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(3)", "(4)", "(5)", "(6)"]),
    ("11", ["(1)", "(2)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(3)"]),
    ("14", ["", "(a)", "(b)", "(c)"]),
    ("15", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(3)", "(4)"]),
    ("16", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["(1)", "(2)", "(3)"]),
    ("20", ["(1)", "(2)", "(3)", "(4)"]),
    ("21", ["(1)", "(2)", "(3)", "(4)"]),
    ("22", [""]),
    ("23", [""]),
    ("24", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("25", ["", "(a)"]),
    ("26", [""]),
    ("27", ["(1)", "(2)", "(3)", "(4)"]),
    ("28", [""]),
    ("29", ["(1)", "(2)"]),
    ("30", [""]),
    ("31", ["", "(a)"]),
    ("32", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)"]),
    ("33", ["(1)", "(2)", "(3)", "(4)"]),
    ("34", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)"]),
    ("35", ["(1)", "(2)", "(3)", "(4)"]),
    ("36", [""]),
    ("37", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("38", ["", "(a)"]),
    ("39", [""]),
    ("40", ["", "(a)"]),
    ("41", [""]),
    ("42", [""]),
    ("43", ["(1)", "(2)"]),
    ("44", ["", "(a)"]),
    ("45", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)"])]


/-- Indian Institute of Petroleum and Energy Act, 2017: every section's subdivision paths. Source: India Code the-indian-institute-of-petroleum-and-energy-act-2017. -/
def index : ActIndex := {
  id := "indian-institute-of-petroleum-and-energy-act-2017", title := "Indian Institute of Petroleum and Energy Act, 2017",
  sections := s1}

theorem section_count : index.sections.length = 45 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.IndianInstituteOfPetroleumAndEnergyAct2017
