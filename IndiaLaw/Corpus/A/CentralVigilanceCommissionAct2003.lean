import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CentralVigilanceCommissionAct2003
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(da)", "(e)", "(f)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(3)(a)", "(4)", "(5)", "(6)"]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(6)(a)", "(6)(b)", "(7)", "(7)(a)", "(7)(b)"]),
    ("6", ["(1)", "(2)", "(3)", "(3)(a)", "(4)"]),
    ("7", [""]),
    ("8", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(c)(i)", "(2)(c)(ii)"]),
    ("8A", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("8B", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)"]),
    ("9", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(6)(a)"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["", "(a)", "(b)", "(c)", "(d)", "(e)"]),
    ("11A", ["(1)", "(2)"]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["(1)", "(2)", "(3)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", ["(1)", "(2)", "(3)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("21", ["(1)", "(2)", "(2)(a)"]),
    ("22", [""]),
    ("23", ["(1)", "(2)"]),
    ("24", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("25", ["", "(a)", "(a)(i)", "(a)(ii)", "(a)(iii)", "(a)(iv)", "(a)(v)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("26", ["", "(a)", "(b)", "(1)", "(2)", "(3)", "(1)#2", "(1)(a)", "(1)(b)", "(1)(c)", "(3)#2", "(3)(a)", "(1)#3", "(2)#2", "(1)#4", "(2)#3", "(2)(c)", "(1)#5", "(1)(a)#2", "(2)#4"]),
    ("27", ["(1)", "(2)", "(2)(i)"])]


/-- Central Vigilance Commission Act, 2003: every section's subdivision paths. Source: India Code the-central-vigilance-commission-act-2003. -/
def index : ActIndex := {
  id := "central-vigilance-commission-act-2003", title := "Central Vigilance Commission Act, 2003",
  sections := s1}

theorem section_count : index.sections.length = 30 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CentralVigilanceCommissionAct2003
