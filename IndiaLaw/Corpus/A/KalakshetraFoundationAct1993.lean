import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.KalakshetraFoundationAct1993
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)", "(p)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(3)", "(4)"]),
    ("6", ["(1)", "(2)", "(2)(a)"]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["", "(i)", "(ii)", "(iii)", "(iv)"]),
    ("10", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("11", ["", "(a)", "(b)", "(b)(i)", "(b)(ii)", "(b)(iii)", "(c)", "(d)", "(e)"]),
    ("12", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("13", ["(1)", "(2)", "(3)", "(4)", "(4)(a)"]),
    ("14", ["(1)", "(2)"]),
    ("15", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("16", [""]),
    ("17", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("18", ["", "(i)", "(ii)", "(iii)"]),
    ("19", ["(1)", "(2)", "(3)"]),
    ("20", [""]),
    ("21", [""]),
    ("22", ["(1)", "(2)", "(3)"]),
    ("23", [""]),
    ("24", ["(1)", "(2)", "(3)", "(4)"]),
    ("25", ["(1)", "(2)", "(3)"]),
    ("26", [""]),
    ("27", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("28", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("29", [""]),
    ("30", [""]),
    ("31", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)"]),
    ("32", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)"]),
    ("33", [""]),
    ("34", ["(1)", "(2)"]),
    ("35", ["(1)", "(2)", "(2)(i)", "(2)(i)#2", "(2)(ii)", "(2)(ii)(a)", "(2)(ii)(b)", "(2)(ii)(c)", "(2)(ii)(d)"])]


/-- Kalakshetra Foundation Act, 1993: every section's subdivision paths. Source: India Code the-kalakshetra-foundation-act-1993. -/
def index : ActIndex := {
  id := "kalakshetra-foundation-act-1993", title := "Kalakshetra Foundation Act, 1993",
  sections := s1}

theorem section_count : index.sections.length = 35 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.KalakshetraFoundationAct1993
