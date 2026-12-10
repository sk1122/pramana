import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AurovilleFoundationAct1988
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)", "(4)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)"]),
    ("11", ["(1)", "(1)(i)", "(1)(i)(a)", "(1)(i)(b)", "(1)(i)(c)", "(1)(ii)", "(2)", "(3)", "(4)", "(5)", "(5)(a)"]),
    ("12", ["(1)", "(2)", "(3)", "(4)"]),
    ("13", [""]),
    ("14", ["(1)", "(2)"]),
    ("15", ["(1)", "(2)", "(3)", "(4)"]),
    ("16", ["(1)", "(2)"]),
    ("17", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("18", ["(1)", "(2)", "(3)"]),
    ("19", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)"]),
    ("20", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)"]),
    ("21", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(5)", "(6)", "(7)"]),
    ("22", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("23", [""]),
    ("24", ["(1)", "(2)", "(3)"]),
    ("25", [""]),
    ("26", ["(1)", "(2)", "(3)", "(4)"]),
    ("27", [""]),
    ("28", ["", "(a)"]),
    ("29", ["", "(a)"]),
    ("30", [""]),
    ("31", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)"]),
    ("32", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(3)"]),
    ("33", [""]),
    ("34", ["(1)", "(2)"])]


/-- Auroville Foundation Act, 1988: every section's subdivision paths. Source: India Code the-auroville-foundation-act-1988. -/
def index : ActIndex := {
  id := "auroville-foundation-act-1988", title := "Auroville Foundation Act, 1988",
  sections := s1}

theorem section_count : index.sections.length = 34 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AurovilleFoundationAct1988
