import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AllIndiaCouncilForTechnicalEducationAct1987
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(d)", "(4)(e)", "(4)(f)", "(4)(f)(i)", "(4)(f)(ii)", "(4)(f)(iii)", "(4)(f)(iv)", "(4)(f)(v)", "(4)(g)", "(4)(h)", "(4)(i)", "(4)(j)", "(4)(k)", "(4)(l)", "(4)(m)", "(4)(m)(i)", "(4)(m)(ii)", "(4)(m)(iii)", "(4)(m)(iv)", "(4)(m)(v)", "(4)(m)(vi)", "(4)(m)(vii)", "(4)(n)", "(4)(o)", "(4)(p)", "(4)(q)", "(4)(r)", "(4)(s)", "(4)(t)", "(5)", "(5)(a)", "(5)(b)", "(5)(c)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)"]),
    ("6", ["", "(a)"]),
    ("7", ["(1)", "(2)"]),
    ("8", ["(1)", "(2)"]),
    ("9", [""]),
    ("10", ["", "(a)", "(b)", "(c)", "(c)(i)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)", "(p)", "(q)", "(r)", "(s)", "(t)", "(u)", "(v)"]),
    ("11", ["(1)", "(2)", "(3)", "(4)"]),
    ("12", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(3)", "(4)", "(5)"]),
    ("13", ["(1)", "(1)(i)", "(1)(ii)", "(1)(iii)", "(1)(iv)", "(1)(v)", "(2)", "(3)", "(4)"]),
    ("14", ["(1)", "(1)(i)", "(1)(ii)", "(1)(iii)", "(1)(iv)", "(2)", "(3)", "(4)"]),
    ("15", [""]),
    ("16", ["(1)", "(2)", "(3)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["(1)", "(2)", "(3)", "(4)"]),
    ("20", ["(1)", "(2)"]),
    ("21", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)", "(3)(a)"]),
    ("22", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)"]),
    ("23", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"]),
    ("24", [""]),
    ("25", ["(1)", "(2)", "(2)(i)"])]


/-- All India Council for Technical Education Act, 1987: every section's subdivision paths. Source: India Code the-all-india-council-for-technical-education-act-1987. -/
def index : ActIndex := {
  id := "all-india-council-for-technical-education-act-1987", title := "All India Council for Technical Education Act, 1987",
  sections := s1}

theorem section_count : index.sections.length = 25 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AllIndiaCouncilForTechnicalEducationAct1987
