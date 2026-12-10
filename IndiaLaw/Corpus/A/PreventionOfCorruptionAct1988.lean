import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PreventionOfCorruptionAct1988
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(aa)", "(b)", "(c)", "(c)(i)", "(c)(ii)", "(c)(iii)", "(c)(iv)", "(c)(v)", "(c)(vi)", "(c)(vii)", "(c)(viii)", "(c)(ix)", "(c)(x)", "(c)(xi)", "(c)(xii)", "(a)#2", "(b)#2"]),
    ("3", ["(1)", "(1)(a)", "(2)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("6", ["(1)", "(2)"]),
    ("7", ["", "(a)", "(a)(i)", "(a)(ii)"]),
    ("7A", [""]),
    ("8", ["(1)", "(1)(i)", "(2)"]),
    ("9", ["(1)", "(1)(a)", "(2)", "(3)", "(3)(a)", "(3)(a)(i)", "(3)(a)(ii)", "(3)(a)(iii)", "(3)(b)", "(3)(c)", "(4)", "(5)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["(1)", "(1)(a)", "(2)"]),
    ("14", [""]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["", "(a)", "(b)", "(c)"]),
    ("17A", ["", "(a)", "(b)", "(c)"]),
    ("17B", ["(1)", "(2)", "(3)", "(4)"]),
    ("17C", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(1)#2", "(2)#2", "(3)#2", "(3)(a)", "(3)(b)"]),
    ("17E", ["", "(a)", "(b)"]),
    ("17F", ["(1)", "(2)"]),
    ("17G", [""]),
    ("18", [""]),
    ("18A", ["(1)", "(2)"]),
    ("19", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(c)(i)", "(1)(a)#2", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(4)", "(4)(a)", "(4)(b)"]),
    ("20", [""]),
    ("21", ["", "(a)", "(b)", "(c)", "(c)(i)"]),
    ("22", ["", "(a)", "(b)", "(c)", "(d)", "(a)#2"]),
    ("23", [""]),
    ("24", [""]),
    ("25", ["(1)", "(2)"]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", ["", "(a)", "(b)", "(c)", "(c)(i)", "(c)(ii)", "(a)#2", "(b)#2", "(b)(iii)", "(b)(iv)"]),
    ("29A", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("30", ["(1)", "(2)"])]


/-- Prevention of Corruption Act, 1988: every section's subdivision paths. Source: India Code the-prevention-of-corruption-act-1988. -/
def index : ActIndex := {
  id := "prevention-of-corruption-act-1988", title := "Prevention of Corruption Act, 1988",
  sections := s1}

theorem section_count : index.sections.length = 39 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PreventionOfCorruptionAct1988
