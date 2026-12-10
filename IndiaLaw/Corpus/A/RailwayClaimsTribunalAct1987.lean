import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RailwayClaimsTribunalAct1987
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(4)", "(5)"]),
    ("5", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(3)", "(3)(a)", "(4)", "(5)", "(6)"]),
    ("6", ["(1)", "(2)"]),
    ("7", ["", "(a)"]),
    ("8", ["(1)", "(2)", "(3)"]),
    ("9", [""]),
    ("10", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("11", [""]),
    ("12", ["(1)", "(2)", "(3)"]),
    ("13", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(a)(ii)", "(1A)", "(1B)", "(2)"]),
    ("14", ["(1)", "(2)"]),
    ("15", [""]),
    ("16", ["(1)", "(2)"]),
    ("17", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("18", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(f)", "(3)(g)", "(3)(h)", "(3)(i)"]),
    ("19", ["(1)", "(2)"]),
    ("20", [""]),
    ("21", [""]),
    ("22", ["(1)", "(2)"]),
    ("23", ["(1)", "(2)", "(3)"]),
    ("24", ["(1)", "(2)", "(2)(b)"]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", ["(1)", "(2)"]),
    ("30", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(3)"]),
    ("30A", ["", "(a)", "(b)", "(c)", "(d)"])]


/-- Railway Claims Tribunal Act, 1987: every section's subdivision paths. Source: India Code the-railway-claims-tribunal-act-1987. -/
def index : ActIndex := {
  id := "railway-claims-tribunal-act-1987", title := "Railway Claims Tribunal Act, 1987",
  sections := s1}

theorem section_count : index.sections.length = 31 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RailwayClaimsTribunalAct1987
