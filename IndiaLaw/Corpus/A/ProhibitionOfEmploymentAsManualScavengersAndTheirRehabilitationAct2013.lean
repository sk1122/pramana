import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ProhibitionOfEmploymentAsManualScavengersAndTheirRehabilitationAct2013
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(e)", "(1)(e)(i)", "(1)(e)(ii)", "(1)(g)", "(1)(a)#2", "(1)(b)#2", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(n)", "(1)(o)", "(1)(p)", "(1)(q)", "(1)(r)", "(1)(s)", "(2)", "(3)"]),
    ("3", [""]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("5", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(3)"]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("12", ["(1)", "(2)", "(3)"]),
    ("13", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(2)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)"]),
    ("16", [""]),
    ("17", ["", "(i)"]),
    ("18", [""]),
    ("19", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("20", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)", "(4)"]),
    ("21", ["(1)", "(2)"]),
    ("22", [""]),
    ("23", ["(1)", "(2)", "(2)(a)"]),
    ("24", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(d)", "(2)(d)(i)", "(2)(d)(ii)", "(2)(d)(iii)", "(2)(d)(iv)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(d)(i)", "(3)(e)", "(3)(f)", "(3)(g)", "(3)(h)", "(3)(i)", "(4)", "(5)"]),
    ("25", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("26", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(2)"]),
    ("27", ["", "(a)", "(b)", "(c)"]),
    ("28", [""]),
    ("29", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(g)(i)", "(2)(g)(ii)", "(2)(g)(iii)", "(2)(g)(iv)", "(2)(g)(v)", "(2)(g)(vi)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(3)"]),
    ("30", ["", "(a)", "(b)", "(c)"]),
    ("31", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("32", ["(1)", "(2)"]),
    ("33", ["(1)", "(2)"]),
    ("34", [""]),
    ("35", [""]),
    ("36", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(3)", "(4)"]),
    ("37", ["(1)", "(1)(a)", "(2)"]),
    ("38", ["(1)", "(2)"]),
    ("39", ["(1)", "(2)"])]


/-- Prohibition of Employment As Manual Scavengers and Their Rehabilitation Act, 2013: every section's subdivision paths. Source: India Code the-prohibition-of-employment-as-manual-scavengers-and-their-rehabilitation-act-2013. -/
def index : ActIndex := {
  id := "prohibition-of-employment-as-manual-scavengers-and-their-rehabilitation-act-2013", title := "Prohibition of Employment As Manual Scavengers and Their Rehabilitation Act, 2013",
  sections := s1}

theorem section_count : index.sections.length = 39 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ProhibitionOfEmploymentAsManualScavengersAndTheirRehabilitationAct2013
