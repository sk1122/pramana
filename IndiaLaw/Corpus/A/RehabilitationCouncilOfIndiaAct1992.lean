import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RehabilitationCouncilOfIndiaAct1992
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(ma)", "(1)(n)", "(1)(n)(i)", "(1)(n)(ii)", "(1)(n)(iii)", "(1)(n)(iv)", "(1)(n)(v)", "(1)(n)(vi)", "(1)(n)(vii)", "(1A)", "(2)"]),
    ("3", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(f)", "(3)(g)", "(3)(h)", "(3)(i)", "(3)(j)", "(4)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("5", ["", "(a)"]),
    ("6", ["", "(a)"]),
    ("7", ["(1)", "(2)", "(3)", "(4)"]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", [""]),
    ("10", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)"]),
    ("11", ["(1)", "(2)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2A)", "(3)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(3)"]),
    ("16", ["(1)", "(2)", "(3)", "(4)"]),
    ("17", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(3)", "(3)(i)", "(3)(ii)", "(4)"]),
    ("22", ["(1)", "(2)"]),
    ("23", ["(1)", "(2)"]),
    ("24", ["(1)", "(2)"]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)", "(p)"]),
    ("30", [""])]


/-- Rehabilitation Council of India Act, 1992: every section's subdivision paths. Source: India Code the-rehabilitation-council-of-india-act-1992. -/
def index : ActIndex := {
  id := "rehabilitation-council-of-india-act-1992", title := "Rehabilitation Council of India Act, 1992",
  sections := s1}

theorem section_count : index.sections.length = 30 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RehabilitationCouncilOfIndiaAct1992
