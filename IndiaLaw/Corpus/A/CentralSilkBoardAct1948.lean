import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CentralSilkBoardAct1948
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(aa)", "(b)", "(ba)", "(bb)", "(bc)", "(c)", "(ca)", "(cb)", "(cc)", "(d)", "(e)", "(ea)", "(eb)", "(ec)", "(ec)(i)", "(ec)(ii)", "(ed)", "(ee)", "(ef)", "(f)", "(g)"]),
    ("4", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(f)", "(3)(g)", "(3)(h)", "(3)(i)", "(3)(j)", "(4)", "(5)", "(6)", "(6)(a)", "(6)(b)"]),
    ("4A", ["", "(a)"]),
    ("5", ["(1)", "(2)", "(3)"]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(d)", "(2)(e)", "(2)(f)", "(3)", "(3)(a)"]),
    ("8A", ["(1)", "(1)(a)", "(1)(b)", "(1)(b)(i)", "(1)(b)(ii)", "(1)(b)(iii)", "(1)(c)", "(2)", "(3)", "(4)", "(4)(i)", "(5)"]),
    ("8B", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(2)(v)", "(2)(vi)", "(2)(vii)", "(2)(viii)", "(2)(ix)"]),
    ("8C", ["(1)", "(2)", "(2)(a)"]),
    ("8D", ["(1)", "(2)"]),
    ("8E", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(4)"]),
    ("8F", [""]),
    ("8G", ["(1)", "(2)", "(3)"]),
    ("8H", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(a)(i)", "(3)(b)", "(1)#2", "(2)#2", "(3)#2", "(4)", "(5)"]),
    ("8J", [""]),
    ("9", ["(1)", "(2)"]),
    ("10", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(5)", "(6)", "(7)"]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("12A", [""]),
    ("13", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(2)(v)", "(2)(vi)", "(2)(vii)", "(2)(viii)", "(2)(ix)", "(2)(x)", "(2)(xi)", "(2)(xii)", "(2)(xiv)", "(2)(xiv)(xv)", "(2)(xva)", "(2)(xvb)", "(2)(xvc)", "(2)(xvca)", "(2)(xvcb)", "(2)(xvcb)(xvi)", "(2)(xvcb)(xvii)", "(2)(xvcb)(xix)", "(2)(xvcb)(xx)"]),
    ("13A", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)"]),
    ("13B", [""]),
    ("14", ["(1)", "(1)(a)", "(2)", "(3)", "(3)(a)"]),
    ("14A", [""]),
    ("14B", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("15", [""]),
    ("15A", [""]),
    ("16", [""]),
    ("16A", [""]),
    ("17", ["(a)"])]


/-- Central Silk Board Act, 1948: every section's subdivision paths. Source: India Code the-central-silk-board-act-1948. -/
def index : ActIndex := {
  id := "central-silk-board-act-1948", title := "Central Silk Board Act, 1948",
  sections := s1}

theorem section_count : index.sections.length = 34 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CentralSilkBoardAct1948
