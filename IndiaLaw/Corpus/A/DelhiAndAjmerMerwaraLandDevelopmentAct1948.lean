import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DelhiAndAjmerMerwaraLandDevelopmentAct1948
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", ["", "(a)", "(b)", "(b)(i)", "(c)", "(d)"]),
    ("3", ["(1)", "(1)(a)", "(2)", "(4)", "(5)", "(6)", "(7)"]),
    ("4", ["(1)", "(1)(i)", "(1)(ii)", "(1)(iii)", "(1)(iv)", "(1)(v)", "(1)(vi)", "(1)(vii)", "(1)(viii)", "(1)(x)", "(1)(x)(xi)", "(1)(x)(xiii)", "(1)(x)(xiv)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(2)(v)"]),
    ("5", ["(1)", "(1)(a)", "(2)"]),
    ("6", [""]),
    ("7", [""]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)"]),
    ("10", ["(1)", "(2)", "(3)", "(4)"]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["(1)", "(1)(a)", "(2)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["(1)", "(2)"]),
    ("18", ["", "(a)"]),
    ("19", [""]),
    ("20", ["", "(a)", "(b)"]),
    ("21", ["(1)", "(2)", "(3)"]),
    ("22", ["", "(a)"]),
    ("23", [""]),
    ("24", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("25", ["(1)", "(1)(a)", "(1)(a)(i)", "(2)", "(2)(a)", "(3)"]),
    ("26", [""]),
    ("27", ["(1)", "(2)"]),
    ("28", [""]),
    ("29", [""]),
    ("30", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("31", [""]),
    ("32", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(2)(l)", "(2)(m)"]),
    ("33", ["(1)", "(2)"])]


/-- Delhi and Ajmer Merwara Land Development Act, 1948: every section's subdivision paths. Source: India Code the-delhi-and-ajmer-merwara-land-development-act-1948. -/
def index : ActIndex := {
  id := "delhi-and-ajmer-merwara-land-development-act-1948", title := "Delhi and Ajmer Merwara Land Development Act, 1948",
  sections := s1}

theorem section_count : index.sections.length = 33 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["3"] := by decide +kernel

end IndiaLaw.Corpus.A.DelhiAndAjmerMerwaraLandDevelopmentAct1948
