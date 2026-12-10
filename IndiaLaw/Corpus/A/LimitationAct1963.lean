import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.LimitationAct1963
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(a)(i)", "(a)(ii)", "(a)(iii)", "(b)", "(c)", "(d)", "(e)", "(e)(i)", "(e)(ii)", "(f)", "(g)", "(h)", "(i)", "(i)(i)", "(i)(ii)", "(j)", "(k)", "(l)", "(m)", "(n)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(a)(ii)", "(2)(b)", "(2)(b)(i)", "(2)(b)(ii)", "(2)(c)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(2)(a)"]),
    ("12", ["(1)", "(2)", "(3)", "(4)"]),
    ("13", [""]),
    ("14", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)"]),
    ("15", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("16", ["(1)", "(2)", "(3)"]),
    ("17", ["(1)", "(1)(a)", "(1)(a)(i)", "(2)"]),
    ("18", ["(1)", "(2)", "(2)(a)"]),
    ("19", ["", "(a)", "(b)"]),
    ("20", ["(1)", "(2)", "(3)", "(3)(a)"]),
    ("21", ["(1)", "(2)"]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", ["(1)", "(2)", "(3)"]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", ["(1)", "(2)", "(3)", "(4)"]),
    ("30", ["", "(a)", "(b)", "(a)#2", "(b)#2"]),
    ("31", ["", "(a)", "(a)#2", "(a)(i)", "(c)", "(a)#3", "(b)", "(b)#2", "(a)#4", "(b)#3", "(b)(i)", "(a)#5", "(a)#6", "(b)#4", "(a)#7", "(a)#8", "(c)#2"])]


/-- Limitation Act, 1963: every section's subdivision paths. Source: India Code the-limitation-act-1963. -/
def index : ActIndex := {
  id := "limitation-act-1963", title := "Limitation Act, 1963",
  sections := s1}

theorem section_count : index.sections.length = 31 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.LimitationAct1963
