import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SeedsAct1966
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)", "(10)", "(11)", "(11)(i)", "(11)(ii)", "(11)(iii)", "(11)(iv)", "(12)", "(13)", "(14)", "(15)"]),
    ("3", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("4", ["(1)", "(2)"]),
    ("5", [""]),
    ("6", ["", "(a)", "(b)"]),
    ("7", ["", "(a)", "(b)", "(c)"]),
    ("8", [""]),
    ("8A", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(3)"]),
    ("8B", [""]),
    ("8C", [""]),
    ("8D", [""]),
    ("8E", ["", "(i)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", ["", "(a)"]),
    ("11", ["(1)", "(2)", "(3)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)"]),
    ("14", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)", "(3)", "(4)", "(5)"]),
    ("15", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(5)"]),
    ("16", ["(1)", "(2)", "(3)", "(4)"]),
    ("17", ["", "(a)"]),
    ("18", [""]),
    ("19", ["", "(a)", "(a)(i)"]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(2)(a)"]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(ff)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(3)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)"])]


/-- Seeds Act, 1966: every section's subdivision paths. Source: India Code the-seeds-act-1966. -/
def index : ActIndex := {
  id := "seeds-act-1966", title := "Seeds Act, 1966",
  sections := s1}

theorem section_count : index.sections.length = 30 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SeedsAct1966
