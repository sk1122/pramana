import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.GovernmentSecuritiesAct2006
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)", "(4)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)"]),
    ("3", ["", "(i)", "(i)#2"]),
    ("4", ["(1)", "(2)", "(3)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", ["", "(a)"]),
    ("9", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(2)", "(3)"]),
    ("12", ["(1)", "(2)", "(3)", "(4)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(2)"]),
    ("16", [""]),
    ("17", ["(1)", "(2)"]),
    ("18", [""]),
    ("19", ["", "(a)"]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", ["(1)", "(2)"]),
    ("24", [""]),
    ("25", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)", "(3)(a)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(5)", "(5)(a)", "(5)(b)", "(5)(c)", "(5)(a)#2", "(5)(b)#2"]),
    ("26", [""]),
    ("27", ["", "(a)"]),
    ("28", ["(1)", "(2)"]),
    ("29", ["(1)", "(2)", "(2)(i)", "(2)(ii)"]),
    ("30", ["(1)", "(3)"]),
    ("31", ["(1)", "(2)", "(3)"]),
    ("31A", ["", "(a)", "(b)"]),
    ("32", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(3)"]),
    ("33", [""]),
    ("34", ["(1)", "(2)"]),
    ("35", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)"])]


/-- Government Securities Act, 2006: every section's subdivision paths. Source: India Code the-government-securities-act-2006. -/
def index : ActIndex := {
  id := "government-securities-act-2006", title := "Government Securities Act, 2006",
  sections := s1}

theorem section_count : index.sections.length = 36 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["30"] := by decide +kernel

end IndiaLaw.Corpus.A.GovernmentSecuritiesAct2006
