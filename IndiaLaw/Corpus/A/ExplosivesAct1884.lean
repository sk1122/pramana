import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ExplosivesAct1884
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(1)#2"]),
    ("3", [""]),
    ("4", ["", "(a)", "(b)", "(a)#2", "(d)", "(e)", "(f)", "(g)", "(a)#3", "(h)", "(j)"]),
    ("5", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(ee)", "(2)(eea)", "(2)(eeb)", "(2)(f)"]),
    ("5A", ["", "(a)"]),
    ("6", ["(1)", "(1)(a)", "(2)"]),
    ("6A", ["", "(a)", "(b)", "(b)(i)"]),
    ("6B", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)"]),
    ("6C", ["(1)", "(1)(a)", "(1)(a)(i)", "(2)"]),
    ("6D", [""]),
    ("6E", ["(1)", "(3)", "(3)(a)", "(4)", "(6)", "(7)", "(8)", "(9)"]),
    ("6F", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(1)#2"]),
    ("9", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(d)", "(4)(e)"]),
    ("9A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("9B", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(3)(a)", "(3)(a)(i)"]),
    ("9C", ["(1)", "(2)", "(2)(a)"]),
    ("10", [""]),
    ("11", ["", "(a)"]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("17A", ["", "(a)"]),
    ("18", ["(1)", "(2)", "(3)", "(4)", "(7)", "(8)"])]


/-- Explosives Act, 1884: every section's subdivision paths. Source: India Code the-explosives-act-1884. -/
def index : ActIndex := {
  id := "explosives-act-1884", title := "Explosives Act, 1884",
  sections := s1}

theorem section_count : index.sections.length = 27 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["6E", "18"] := by decide +kernel

end IndiaLaw.Corpus.A.ExplosivesAct1884
