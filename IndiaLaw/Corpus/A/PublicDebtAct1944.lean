import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PublicDebtAct1944
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(3)"]),
    ("1A", [""]),
    ("2", ["", "(1)", "(1A)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(b)", "(3)", "(4)"]),
    ("3", ["(1)", "(1)(i)", "(1)(i)(a)", "(2)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(4)"]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", ["", "(a)"]),
    ("9", [""]),
    ("9A", [""]),
    ("9B", ["(1)", "(2)", "(3)", "(4)"]),
    ("9C", ["(1)", "(2)", "(2)(a)", "(3)", "(4)", "(5)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(3)"]),
    ("12", ["(1)", "(2)", "(3)", "(4)"]),
    ("13", [""]),
    ("14", ["(1)", "(2)", "(3)"]),
    ("15", [""]),
    ("16", ["(1)", "(2)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", ["(1)", "(2)"]),
    ("28", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)", "(2)(n)", "(2)(o)", "(2)(p)", "(2)(q)", "(3)"]),
    ("29", [""]),
    ("30", [""])]


/-- Public Debt Act, 1944: every section's subdivision paths. Source: India Code the-public-debt-act-1944. -/
def index : ActIndex := {
  id := "public-debt-act-1944", title := "Public Debt Act, 1944",
  sections := s1}

theorem section_count : index.sections.length = 34 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["1", "5"] := by decide +kernel

end IndiaLaw.Corpus.A.PublicDebtAct1944
