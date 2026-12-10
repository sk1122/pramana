import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.TokyoConventionAct1975
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(b)", "(1)(b)(i)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(e)(i)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(2)", "(2)(i)", "(2)(ii)", "(2)(ii)(a)"]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", [""]),
    ("5", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(a)(i)#2", "(2)", "(3)", "(4)", "(4)(a)", "(5)", "(5)(a)", "(5)(a)(i)", "(6)", "(6)(a)", "(6)(a)(i)", "(6)(b)", "(6)(b)(i)"]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)", "(5)(a)"]),
    ("8", ["(1)", "(2)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["", "(a)"])]


/-- Tokyo Convention Act, 1975: every section's subdivision paths. Source: India Code the-tokyo-convention-act-1975. -/
def index : ActIndex := {
  id := "tokyo-convention-act-1975", title := "Tokyo Convention Act, 1975",
  sections := s1}

theorem section_count : index.sections.length = 11 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.TokyoConventionAct1975
