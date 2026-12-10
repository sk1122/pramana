import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ForeignMarriageAct1969
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(e)(i)", "(e)(ii)", "(e)(iii)"]),
    ("3", [""]),
    ("4", ["", "(a)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["", "(a)"]),
    ("8", ["(1)", "(2)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(2)", "(3)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)"]),
    ("14", ["(1)", "(2)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("18", ["(1)", "(1)(i)", "(1)(i)(a)", "(2)", "(2)(a)", "(3)", "(3)(a)", "(3)(a)(i)", "(3)(b)", "(3)(b)(i)", "(3)(c)", "(3)(c)(i)", "(3)(d)", "(4)"]),
    ("19", ["(1)", "(2)"]),
    ("20", ["", "(a)"]),
    ("21", ["", "(a)"]),
    ("22", [""]),
    ("23", [""]),
    ("24", ["(1)", "(1)(a)", "(1)(a)(i)", "(2)"]),
    ("25", [""]),
    ("26", ["(1)", "(2)"]),
    ("27", [""]),
    ("28", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(3)"]),
    ("29", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("30", ["", "(i)"])]


/-- Foreign Marriage Act, 1969: every section's subdivision paths. Source: India Code the-foreign-marriage-act-1969. -/
def index : ActIndex := {
  id := "foreign-marriage-act-1969", title := "Foreign Marriage Act, 1969",
  sections := s1}

theorem section_count : index.sections.length = 30 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ForeignMarriageAct1969
