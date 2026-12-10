import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.FamilyCourtsAct1984
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)", "(3)(a)", "(4)", "(4)(a)", "(5)", "(6)"]),
    ("5", ["", "(a)", "(b)", "(c)"]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(1)(a)", "(1)(a)#2", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(2)", "(2)(a)"]),
    ("8", ["", "(a)", "(b)", "(c)", "(c)(i)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", ["(1)", "(2)", "(3)"]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["(1)", "(2)"]),
    ("17", [""]),
    ("18", ["(1)", "(2)", "(3)"]),
    ("19", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("22", ["(1)", "(2)"]),
    ("23", ["(1)", "(2)", "(2)(a)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(d)(i)", "(3)(d)(ii)", "(3)(d)(iii)", "(3)(d)(iv)", "(3)(d)(v)", "(3)(e)", "(3)(f)", "(3)(g)", "(3)(h)", "(3)(i)"])]


/-- Family Courts Act, 1984: every section's subdivision paths. Source: India Code the-family-courts-act-1984. -/
def index : ActIndex := {
  id := "family-courts-act-1984", title := "Family Courts Act, 1984",
  sections := s1}

theorem section_count : index.sections.length = 23 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.FamilyCourtsAct1984
