import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.EnemyPropertyAct1968
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(3)"]),
    ("5A", [""]),
    ("5B", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", ["(1)", "(2)", "(2)(i)", "(2)(ia)", "(2)(ia)(ii)", "(2)(ia)(iii)", "(2)(ia)(iv)", "(2)(iva)", "(2)(iva)(vi)", "(2)(iva)(vii)", "(2)(iva)(viii)", "(2)(iva)(ix)", "(2)(iva)(x)"]),
    ("8A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)"]),
    ("9", [""]),
    ("10", ["(1)", "(2)"]),
    ("10A", ["(1)", "(2)"]),
    ("11", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)"]),
    ("12", [""]),
    ("13", ["", "(a)", "(a)(i)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)"]),
    ("16", ["(1)", "(2)"]),
    ("17", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)"]),
    ("18", [""]),
    ("18A", [""]),
    ("18B", [""]),
    ("18C", [""]),
    ("19", [""]),
    ("20", ["(1)", "(2)", "(3)", "(4)"]),
    ("21", ["(1)", "(2)", "(2)(a)"]),
    ("22", [""]),
    ("22A", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("23", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(e)", "(3)"]),
    ("24", ["(1)", "(2)"]),
    ("25", ["(1)", "(2)"])]


/-- Enemy Property Act, 1968: every section's subdivision paths. Source: India Code the-enemy-property-act-1968. -/
def index : ActIndex := {
  id := "enemy-property-act-1968", title := "Enemy Property Act, 1968",
  sections := s1}

theorem section_count : index.sections.length = 33 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.EnemyPropertyAct1968
