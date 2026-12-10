import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RajivGandhiNationalAviationUniversityAct2013
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)", "(p)", "(q)", "(r)", "(s)", "(t)", "(u)", "(v)", "(w)", "(x)", "(y)", "(z)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("4", ["", "(i)", "(ii)", "(iii)", "(iv)", "(v)", "(vi)", "(vii)"]),
    ("5", ["(1)", "(1)(i)", "(1)(ii)", "(1)(iii)", "(1)(iv)", "(1)(v)", "(1)(vi)", "(1)(vii)", "(1)(viii)", "(1)(ix)", "(1)(x)", "(1)(xi)", "(1)(xii)", "(1)(xiii)", "(1)(xiv)", "(1)(xv)", "(1)(xvi)", "(1)(xvii)", "(1)(xix)", "(1)(xix)(xx)", "(1)(xix)(xxi)", "(1)(xix)(xxii)", "(1)(xix)(xxiv)", "(1)(xix)(xxv)", "(1)(xix)(xxvi)", "(1)(xix)(xxix)", "(1)(xix)(xxx)", "(1)(xix)(xxxi)", "(1)(xix)(xxxv)", "(1)(xix)(xl)", "(1)(xli)", "(1)(xlii)", "(1)(xliv)", "(1)(xlv)", "(1)(xlvi)", "(2)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)"]),
    ("9", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(5)", "(6)", "(7)", "(8)", "(9)", "(10)", "(11)", "(12)", "(13)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(3)"]),
    ("12", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("13", [""]),
    ("14", ["(1)", "(2)", "(3)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("20", ["(1)", "(2)"]),
    ("21", ["(1)", "(2)", "(3)"]),
    ("22", ["(1)", "(2)"]),
    ("23", ["(1)", "(2)"]),
    ("24", [""]),
    ("25", [""]),
    ("26", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)", "(p)", "(q)", "(r)"]),
    ("27", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("28", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(n)", "(1)(o)", "(1)(p)", "(2)"]),
    ("29", [""]),
    ("30", ["(1)", "(2)", "(3)", "(4)", "(1)#2", "(2)#2", "(3)#2", "(4)#2", "(5)"]),
    ("32", [""]),
    ("33", ["(1)", "(2)"]),
    ("34", ["(1)", "(2)", "(3)", "(4)"]),
    ("35", ["(1)", "(2)"]),
    ("36", [""]),
    ("37", ["(1)", "(2)"]),
    ("38", [""]),
    ("39", [""]),
    ("40", [""]),
    ("41", [""]),
    ("42", [""]),
    ("43", [""]),
    ("44", ["(1)", "(2)"]),
    ("45", ["(1)", "(2)", "(3)"]),
    ("46", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("47", [""]),
    ("48", ["(1)", "(2)"])]


/-- Rajiv Gandhi National Aviation University Act, 2013: every section's subdivision paths. Source: India Code the-rajiv-gandhi-national-aviation-university-act-2013. -/
def index : ActIndex := {
  id := "rajiv-gandhi-national-aviation-university-act-2013", title := "Rajiv Gandhi National Aviation University Act, 2013",
  sections := s1}

theorem section_count : index.sections.length = 47 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RajivGandhiNationalAviationUniversityAct2013
