import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AnusandhanNationalResearchFoundationAct2023
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(3)", "(4)"]),
    ("5", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(a)#2", "(2)(b)#2", "(2)(c)#2", "(2)(d)#2", "(4)"]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(3)", "(3)(a)", "(4)"]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", ["", "(a)", "(b)"]),
    ("10", ["", "(a)", "(b)", "(b)(i)", "(b)(ii)", "(b)(iii)", "(c)"]),
    ("11", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("12", ["(1)", "(2)", "(3)"]),
    ("13", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)", "(3)(a)", "(4)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", ["(1)", "(2)", "(3)", "(4)"]),
    ("17", [""]),
    ("18", ["(1)", "(2)"]),
    ("19", [""]),
    ("20", ["(1)", "(2)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)"]),
    ("24", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)"]),
    ("25", [""]),
    ("26", ["(1)", "(2)"]),
    ("27", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)", "(3)(a)", "(4)"])]


/-- Anusandhan National Research Foundation Act, 2023: every section's subdivision paths. Source: India Code the-anusandhan-national-research-foundation-act-2023. -/
def index : ActIndex := {
  id := "anusandhan-national-research-foundation-act-2023", title := "Anusandhan National Research Foundation Act, 2023",
  sections := s1}

theorem section_count : index.sections.length = 27 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["5"] := by decide +kernel

end IndiaLaw.Corpus.A.AnusandhanNationalResearchFoundationAct2023
