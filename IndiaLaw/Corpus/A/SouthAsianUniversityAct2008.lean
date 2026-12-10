import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SouthAsianUniversityAct2008
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)", "(p)", "(q)", "(r)", "(s)", "(t)", "(u)", "(v)", "(w)", "(x)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)", "(4)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("7", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("8", ["", "(i)", "(ii)", "(iii)", "(iv)", "(v)", "(vi)", "(vii)", "(viii)", "(ix)", "(x)", "(xi)", "(xii)", "(xiii)", "(xiv)", "(xv)", "(xvi)", "(xvii)", "(xix)", "(xix)(xx)", "(xix)(xxi)", "(xix)(xxii)", "(xix)(xxiv)", "(xix)(xxv)", "(xix)(xxvi)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["", "(a)"]),
    ("16", ["(1)", "(2)"]),
    ("17", ["(1)", "(2)"]),
    ("18", [""]),
    ("19", ["(1)", "(2)"]),
    ("20", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(2)", "(3)"]),
    ("21", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(2)"]),
    ("22", [""]),
    ("23", [""]),
    ("24", ["(1)", "(2)"]),
    ("25", ["(1)", "(2)", "(3)"]),
    ("26", ["(1)", "(2)", "(3)", "(4)"]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", [""]),
    ("31", ["(1)", "(2)"]),
    ("32", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(e)(ii)", "(2)(e)(iii)", "(2)(e)(iv)", "(2)(e)(v)"])]


/-- South Asian University Act, 2008: every section's subdivision paths. Source: India Code the-south-asian-university-act-2008. -/
def index : ActIndex := {
  id := "south-asian-university-act-2008", title := "South Asian University Act, 2008",
  sections := s1}

theorem section_count : index.sections.length = 32 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SouthAsianUniversityAct2008
