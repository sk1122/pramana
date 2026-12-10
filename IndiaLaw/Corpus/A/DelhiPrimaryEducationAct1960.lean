import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DelhiPrimaryEducationAct1960
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(b)(i)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)"]),
    ("3", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(4)"]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("11", [""]),
    ("12", ["(1)", "(2)"]),
    ("13", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(6)(i)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)"]),
    ("16", [""]),
    ("17", ["(1)", "(2)"]),
    ("18", ["(1)", "(2)"]),
    ("19", [""]),
    ("20", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("21", [""]),
    ("22", [""]),
    ("23", [""]),
    ("24", ["(1)", "(2)"]),
    ("25", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(3)"]),
    ("26", [""])]


/-- Delhi Primary Education Act, 1960: every section's subdivision paths. Source: India Code the-delhi-primary-education-act-1960. -/
def index : ActIndex := {
  id := "delhi-primary-education-act-1960", title := "Delhi Primary Education Act, 1960",
  sections := s1}

theorem section_count : index.sections.length = 25 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DelhiPrimaryEducationAct1960
