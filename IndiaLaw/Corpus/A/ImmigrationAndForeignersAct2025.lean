import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ImmigrationAndForeignersAct2025
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(g)(i)", "(g)(ii)", "(g)(iii)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)", "(p)", "(r)", "(s)", "(t)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(f)(i)", "(2)(f)(ii)", "(2)(f)(iii)", "(2)(f)(iv)", "(2)(f)(v)", "(2)(f)(vi)", "(2)(f)(vii)", "(2)(f)(viii)", "(2)(f)(ix)", "(2)(f)(x)", "(3)", "(4)"]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(2)", "(3)", "(3)(a)", "(4)"]),
    ("13", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("14", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["(1)", "(1)(i)", "(1)(ii)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)", "(10)", "(11)", "(12)", "(13)", "(13)(a)", "(13)(b)"]),
    ("18", [""]),
    ("19", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(b)"]),
    ("20", ["(1)", "(2)", "(3)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", ["", "(a)", "(b)"]),
    ("24", ["(1)", "(2)", "(2)(i)", "(2)(ii)"]),
    ("25", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("26", [""]),
    ("27", ["(1)", "(2)", "(3)"]),
    ("28", ["", "(a)", "(b)"]),
    ("29", [""]),
    ("30", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(2)(o)", "(2)(p)", "(2)(q)", "(2)(r)", "(2)(s)", "(2)(t)"]),
    ("31", [""]),
    ("32", [""]),
    ("33", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("34", [""]),
    ("35", ["(1)", "(2)"]),
    ("36", ["(1)", "(2)", "(3)", "(3)(i)", "(3)(ii)", "(3)(iii)", "(3)(iv)", "(3)(v)", "(3)(vi)", "(3)(vii)", "(3)(viii)", "(3)(ix)"])]


/-- Immigration and Foreigners Act, 2025: every section's subdivision paths. Source: India Code the-immigration-and-foreigners-act-2025. -/
def index : ActIndex := {
  id := "immigration-and-foreigners-act-2025", title := "Immigration and Foreigners Act, 2025",
  sections := s1}

theorem section_count : index.sections.length = 36 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ImmigrationAndForeignersAct2025
