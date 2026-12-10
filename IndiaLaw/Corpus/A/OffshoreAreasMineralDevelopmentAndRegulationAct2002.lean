import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.OffshoreAreasMineralDevelopmentAndRegulationAct2002
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["(1)", "(2)"]),
    ("4", ["", "(a)", "(b)", "(c)", "(ca)", "(cb)", "(d)", "(e)", "(ea)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)", "(p)", "(q)", "(r)", "(ra)", "(s)", "(t)", "(u)", "(v)", "(va)", "(w)"]),
    ("5", ["(1)", "(2)", "(2)(a)", "(3)", "(3)(a)", "(3)(b)", "(4)"]),
    ("6", ["", "(a)"]),
    ("7", ["(1)", "(2)", "(3)", "(3)(a)", "(4)", "(4)(a)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("9", ["(1)", "(2)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)", "(6)", "(6)(a)", "(6)(b)", "(7)", "(8)", "(9)", "(10)", "(11)", "(11)(a)"]),
    ("13", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)", "(6)", "(6)(a)"]),
    ("13A", ["(1)", "(2)", "(3)"]),
    ("13B", ["(1)", "(2)"]),
    ("13C", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("14", ["", "(a)", "(aa)", "(b)"]),
    ("15", [""]),
    ("16", ["(1)", "(2)"]),
    ("16A", ["(1)", "(2)", "(2)(a)", "(3)", "(4)", "(5)", "(6)"]),
    ("17", ["(1)", "(2)"]),
    ("18", [""]),
    ("19", ["(1)", "(2)", "(3)"]),
    ("19A", [""]),
    ("20", ["(1)", "(2)", "(3)"]),
    ("21", ["(1)", "(2)"]),
    ("22", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(6)", "(7)", "(7)(i)", "(7)(ii)"]),
    ("23", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(2A)", "(3)", "(4)"]),
    ("24", ["(1)", "(2)", "(2)(a)"]),
    ("25", [""]),
    ("26", [""]),
    ("27", [""]),
    ("28", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("29", ["", "(a)"]),
    ("30", ["(1)", "(2)"]),
    ("31", [""]),
    ("32", [""]),
    ("33", [""]),
    ("34", ["(1)", "(2)", "(3)"]),
    ("34B", ["", "(a)"]),
    ("35", ["(1)", "(2)", "(2)(a)", "(2)(aa)", "(2)(ab)", "(2)(b)", "(2)(c)", "(2)(ca)", "(2)(ja)", "(2)(jb)", "(2)(jc)", "(2)(jd)", "(2)(je)", "(2)(jf)", "(2)(jg)", "(2)(jh)", "(2)(ji)", "(2)(jj)", "(2)(jk)", "(2)(jl)", "(2)(jm)", "(2)(k)", "(2)(ka)", "(2)(l)", "(2)(m)", "(2)(p)", "(2)(pa)", "(2)(q)", "(3)"]),
    ("36", [""]),
    ("37", [""]),
    ("38", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(2)(i)"])]


/-- Offshore Areas Mineral Development and Regulation Act, 2002: every section's subdivision paths. Source: India Code the-offshore-areas-mineral-development-and-regulation-act-2002. -/
def index : ActIndex := {
  id := "offshore-areas-mineral-development-and-regulation-act-2002", title := "Offshore Areas Mineral Development and Regulation Act, 2002",
  sections := s1}

theorem section_count : index.sections.length = 44 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.OffshoreAreasMineralDevelopmentAndRegulationAct2002
