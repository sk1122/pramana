import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SeamenSProvidentFundAct1966
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(n)(i)", "(n)(ii)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("4", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)"]),
    ("5", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(4)", "(5)", "(6)"]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(2)", "(3)", "(4)", "(4)(a)", "(4)(a)(i)", "(5)", "(6)", "(7)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)"]),
    ("9", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)", "(4)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(2)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(3)", "(4)"]),
    ("16", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("16A", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("17", ["(1)", "(2)", "(3)", "(3)(a)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", ["(1)", "(2)", "(3)"]),
    ("21", [""]),
    ("22", ["(1)", "(2)"]),
    ("23", [""]),
    ("24", [""]),
    ("24A", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)"])]


/-- Seamen S Provident Fund Act, 1966: every section's subdivision paths. Source: India Code the-seamen-s-provident-fund-act-1966. -/
def index : ActIndex := {
  id := "seamen-s-provident-fund-act-1966", title := "Seamen S Provident Fund Act, 1966",
  sections := s1}

theorem section_count : index.sections.length = 26 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SeamenSProvidentFundAct1966
