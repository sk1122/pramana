import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BondedLabourSystemAbolitionAct1976
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(g)(i)", "(h)", "(i)", "(a)#2", "(j)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(2)(a)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)", "(10)"]),
    ("7", ["(1)", "(2)"]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(f)", "(4)", "(4)(a)", "(4)(b)", "(5)"]),
    ("14", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(2)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(2)"]),
    ("22", [""]),
    ("23", ["(1)", "(2)", "(2)(a)"]),
    ("24", [""]),
    ("25", [""]),
    ("26", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)"]),
    ("27", ["(1)", "(2)"])]


/-- Bonded Labour System Abolition Act, 1976: every section's subdivision paths. Source: India Code the-bonded-labour-system-abolition-act-1976. -/
def index : ActIndex := {
  id := "bonded-labour-system-abolition-act-1976", title := "Bonded Labour System Abolition Act, 1976",
  sections := s1}

theorem section_count : index.sections.length = 27 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BondedLabourSystemAbolitionAct1976
