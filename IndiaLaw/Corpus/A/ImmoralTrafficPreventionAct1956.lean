import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ImmoralTrafficPreventionAct1956
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(aa)", "(c)", "(ca)", "(cb)", "(d)", "(g)", "(g)(i)", "(h)", "(i)", "(j)"]),
    ("2A", [""]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2A)", "(2A)(a)", "(3)"]),
    ("4", ["(1)", "(2)", "(2)(a)"]),
    ("5", ["(1)", "(1)(a)", "(1)(a)(i)", "(3)", "(3)(a)"]),
    ("6", ["(1)", "(1)(a)", "(2)", "(2A)", "(3)", "(3)(a)", "(4)"]),
    ("7", ["(1)", "(1)(a)", "(1A)", "(2)", "(2)(a)", "(3)", "(4)", "(5)"]),
    ("8", ["", "(a)"]),
    ("9", [""]),
    ("10", [""]),
    ("10A", ["(1)", "(1)(a)", "(1)(a)(i)", "(2)", "(3)", "(4)"]),
    ("11", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(2A)", "(2A)(a)", "(2A)(b)", "(3)", "(3)(a)", "(4)"]),
    ("14", ["", "(i)", "(ii)", "(iii)"]),
    ("15", ["(1)", "(2)", "(3)", "(4)", "(5)", "(5A)", "(6)", "(6A)", "(7)"]),
    ("16", ["(1)", "(2)"]),
    ("17", ["(1)", "(1)(i)", "(2)", "(3)", "(4)", "(4)(a)", "(5)", "(6)"]),
    ("17A", [""]),
    ("18", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)", "(5)"]),
    ("19", ["(1)", "(1)(a)", "(2)", "(3)", "(3)(i)"]),
    ("20", ["(1)", "(2)", "(3)", "(4)", "(4)(a)"]),
    ("21", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)", "(9A)", "(9A)(a)", "(9A)(b)", "(10)"]),
    ("21A", [""]),
    ("22", [""]),
    ("22A", ["(1)", "(2)", "(3)", "(4)"]),
    ("22AA", ["(1)", "(2)"]),
    ("22B", [""]),
    ("23", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(bb)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(g)(i)", "(2)(g)(ii)", "(2)(g)(iii)", "(2)(g)(iv)", "(2)(g)(v)", "(2)(g)(vi)", "(2)(g)(vii)", "(2)(g)(viii)", "(2)(g)(ix)", "(2)(g)(x)", "(2)(a)#2", "(2)(a)(xi)", "(2)(a)(xii)", "(2)(a)(xiii)", "(2)(a)(xiv)", "(2)(a)(xv)", "(2)(h)", "(3)", "(4)"]),
    ("24", [""]),
    ("25", ["(1)", "(2)"])]


/-- Immoral Traffic Prevention Act, 1956: every section's subdivision paths. Source: India Code the-immoral-traffic-prevention-act-1956. -/
def index : ActIndex := {
  id := "immoral-traffic-prevention-act-1956", title := "Immoral Traffic Prevention Act, 1956",
  sections := s1}

theorem section_count : index.sections.length = 32 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["5"] := by decide +kernel

end IndiaLaw.Corpus.A.ImmoralTrafficPreventionAct1956
