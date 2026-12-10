import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ForeignTradeDevelopmentAndRegulationAct1992
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(e)(i)", "(e)(ii)", "(g)", "(h)", "(k)", "(l)", "(m)", "(m)(i)", "(m)(ii)", "(a)#2", "(b)#2"]),
    ("3", ["(1)", "(2)", "(3)", "(4)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(3)"]),
    ("7", [""]),
    ("8", ["(1)", "(1)(a)", "(2)"]),
    ("9", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(4)", "(5)"]),
    ("9A", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(b)(i)", "(4)(c)", "(4)(d)"]),
    ("10", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("11", ["", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(a)(i)", "(6)", "(7)", "(8)", "(9)"]),
    ("11A", [""]),
    ("11B", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["", "(a)"]),
    ("14A", ["(1)", "(2)", "(3)", "(3)(a)"]),
    ("14B", ["(1)", "(2)"]),
    ("14C", [""]),
    ("14D", [""]),
    ("14E", ["(1)", "(2)", "(3)"]),
    ("15", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)"]),
    ("16", ["", "(a)"]),
    ("17", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)", "(3)", "(4)"]),
    ("18", [""]),
    ("18A", [""]),
    ("19", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(ea)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(3)"]),
    ("20", ["(1)", "(2)", "(2)(a)", "(3)"])]


/-- Foreign Trade Development and Regulation Act, 1992: every section's subdivision paths. Source: India Code the-foreign-trade-development-and-regulation-act-1992. -/
def index : ActIndex := {
  id := "foreign-trade-development-and-regulation-act-1992", title := "Foreign Trade Development and Regulation Act, 1992",
  sections := s1}

theorem section_count : index.sections.length = 29 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["11"] := by decide +kernel

end IndiaLaw.Corpus.A.ForeignTradeDevelopmentAndRegulationAct1992
