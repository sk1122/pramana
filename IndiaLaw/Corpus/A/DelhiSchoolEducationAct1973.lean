import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DelhiSchoolEducationAct1973
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(e)(i)", "(e)(ii)", "(e)(iii)", "(e)(iv)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(l)(i)", "(l)(ii)", "(l)(iii)", "(m)", "(n)", "(o)", "(p)", "(q)", "(r)", "(s)", "(t)", "(u)", "(v)", "(w)", "(x)"]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("7", ["(1)", "(2)", "(3)", "(4)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(e)(i)", "(3)(f)"]),
    ("16", ["(1)", "(2)", "(3)"]),
    ("17", ["(1)", "(2)", "(3)"]),
    ("18", ["(1)", "(1)(a)", "(2)", "(3)", "(3)(a)", "(5)"]),
    ("19", ["(1)", "(2)", "(3)", "(4)"]),
    ("20", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(6)(a)", "(6)(b)", "(6)(c)"]),
    ("21", [""]),
    ("22", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(4)", "(5)"]),
    ("23", ["(1)", "(2)"]),
    ("24", ["(1)", "(2)", "(3)", "(4)", "(4)(a)"]),
    ("25", [""]),
    ("26", [""]),
    ("27", ["", "(a)"]),
    ("28", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(2)(o)", "(2)(p)", "(2)(q)", "(2)(r)", "(2)(s)", "(2)(t)", "(2)(u)", "(2)(v)", "(2)(w)", "(2)(x)", "(2)(y)", "(3)"]),
    ("29", [""])]


/-- Delhi School Education Act, 1973: every section's subdivision paths. Source: India Code the-delhi-school-education-act-1973. -/
def index : ActIndex := {
  id := "delhi-school-education-act-1973", title := "Delhi School Education Act, 1973",
  sections := s1}

theorem section_count : index.sections.length = 29 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["18"] := by decide +kernel

end IndiaLaw.Corpus.A.DelhiSchoolEducationAct1973
