import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RajivGandhiInstituteOfPetroleumTechnologyAct2007
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)"]),
    ("4", [""]),
    ("5", ["(1)", "(1)(a)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(2)", "(3)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("7", [""]),
    ("8", ["", "(a)", "(b)"]),
    ("9", ["", "(i)", "(ii)", "(iii)", "(iv)", "(v)", "(vi)", "(vii)", "(viii)", "(ix)", "(x)", "(xi)", "(xii)", "(xiii)", "(xiv)", "(xv)", "(xvi)", "(xvii)", "(xix)", "(xix)(xx)", "(xix)(xxi)", "(xix)(xxii)"]),
    ("10", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(3)", "(4)", "(5)", "(6)"]),
    ("11", ["(1)", "(2)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(3)"]),
    ("14", ["", "(a)", "(b)", "(c)"]),
    ("15", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(2)(o)", "(3)", "(4)"]),
    ("16", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["(1)", "(2)", "(3)"]),
    ("20", ["(1)", "(2)", "(3)", "(4)"]),
    ("21", ["(1)", "(2)", "(3)", "(4)"]),
    ("22", [""]),
    ("23", [""]),
    ("24", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("25", ["", "(a)"]),
    ("26", ["(1)", "(2)", "(3)", "(4)"]),
    ("27", ["(1)", "(2)"]),
    ("28", ["", "(a)"]),
    ("29", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)"]),
    ("30", ["(1)", "(2)", "(3)"]),
    ("31", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)"]),
    ("32", ["(1)", "(2)", "(3)"]),
    ("33", [""]),
    ("34", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("35", ["", "(a)"]),
    ("36", [""]),
    ("37", ["", "(a)"]),
    ("38", ["(1)", "(2)"]),
    ("39", ["", "(a)"]),
    ("40", ["(1)", "(2)", "(3)"])]


/-- Rajiv Gandhi Institute of Petroleum Technology Act, 2007: every section's subdivision paths. Source: India Code the-rajiv-gandhi-institute-of-petroleum-technology-act-2007. -/
def index : ActIndex := {
  id := "rajiv-gandhi-institute-of-petroleum-technology-act-2007", title := "Rajiv Gandhi Institute of Petroleum Technology Act, 2007",
  sections := s1}

theorem section_count : index.sections.length = 40 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RajivGandhiInstituteOfPetroleumTechnologyAct2007
