import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DelhiUrbanArtCommissionAct1973
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)"]),
    ("3", ["(1)", "(2)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(i)(i)", "(2)(i)(ii)", "(2)(i)(iii)", "(3)"]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(3)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", ["(1)", "(2)", "(3)", "(4)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(3)"]),
    ("27", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)"])]


/-- Delhi Urban Art Commission Act, 1973: every section's subdivision paths. Source: India Code the-delhi-urban-art-commission-act-1973. -/
def index : ActIndex := {
  id := "delhi-urban-art-commission-act-1973", title := "Delhi Urban Art Commission Act, 1973",
  sections := s1}

theorem section_count : index.sections.length = 27 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DelhiUrbanArtCommissionAct1973
