import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RehabilitationFinanceAdministrationAct1948
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(d)(i)", "(e)", "(e)(i)"]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)"]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", ["", "(a)", "(b)", "(c)"]),
    ("11", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("12", ["", "(a)", "(b)", "(c)"]),
    ("13", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("14", ["", "(a)"]),
    ("15", ["", "(a)"]),
    ("16", ["(1)", "(2)", "(3)", "(4)"]),
    ("17", ["(1)", "(2)", "(3)", "(4)"]),
    ("18", ["(1)", "(2)"]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(2)"]),
    ("22", [""]),
    ("23", [""]),
    ("24", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("25", [""])]


/-- Rehabilitation Finance Administration Act, 1948: every section's subdivision paths. Source: India Code the-rehabilitation-finance-administration-act-1948. -/
def index : ActIndex := {
  id := "rehabilitation-finance-administration-act-1948", title := "Rehabilitation Finance Administration Act, 1948",
  sections := s1}

theorem section_count : index.sections.length = 25 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RehabilitationFinanceAdministrationAct1948
