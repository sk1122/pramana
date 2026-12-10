import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CommissionsForProtectionOfChildRightsAct2005
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(a)(ii)", "(2)(a)(iii)", "(2)(a)(iv)", "(2)(a)(v)", "(3)"]),
    ("4", [""]),
    ("5", ["(1)", "(1)(a)", "(2)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("8", ["(1)", "(1)(a)", "(2)"]),
    ("9", ["", "(a)"]),
    ("10", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("11", ["(1)", "(2)", "(3)"]),
    ("12", [""]),
    ("13", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(j)(i)", "(1)(j)(ii)", "(1)(j)(iii)", "(2)"]),
    ("14", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)"]),
    ("15", ["", "(i)", "(ii)", "(iii)"]),
    ("16", ["(1)", "(2)", "(3)"]),
    ("17", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(a)(ii)", "(2)(a)(iii)", "(2)(a)(iv)", "(2)(a)(v)", "(3)"]),
    ("18", [""]),
    ("19", ["(1)", "(1)(a)", "(2)"]),
    ("20", [""]),
    ("21", ["(1)", "(2)", "(3)"]),
    ("22", [""]),
    ("23", ["(1)", "(2)", "(3)"]),
    ("24", ["", "(a)", "(b)"]),
    ("25", ["", "(a)"]),
    ("26", [""]),
    ("27", ["(1)", "(2)"]),
    ("28", ["(1)", "(2)"]),
    ("29", ["(1)", "(2)", "(3)", "(4)"]),
    ("30", ["(1)", "(2)", "(3)", "(4)"]),
    ("31", [""]),
    ("32", [""]),
    ("33", ["(1)", "(2)"]),
    ("34", [""]),
    ("35", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)"]),
    ("36", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)"]),
    ("37", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"])]


/-- Commissions for Protection of Child Rights Act, 2005: every section's subdivision paths. Source: India Code the-commissions-for-protection-of-child-rights-act-2005. -/
def index : ActIndex := {
  id := "commissions-for-protection-of-child-rights-act-2005", title := "Commissions for Protection of Child Rights Act, 2005",
  sections := s1}

theorem section_count : index.sections.length = 37 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CommissionsForProtectionOfChildRightsAct2005
