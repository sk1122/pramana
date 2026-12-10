import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AntiquitiesAndArtTreasuresAct1972
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(a)(ii)", "(1)(a)(iii)", "(1)(a)(iv)", "(1)(a)(v)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(2)"]),
    ("3", ["(1)", "(2)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["", "(a)", "(b)"]),
    ("7", ["(1)", "(2)"]),
    ("8", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)", "(4)"]),
    ("9", ["(1)", "(2)"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(1)(a)", "(2)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)"]),
    ("14", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(3)", "(3)(a)"]),
    ("15", ["", "(a)"]),
    ("16", ["(1)", "(2)", "(3)", "(4)"]),
    ("17", [""]),
    ("18", ["", "(i)"]),
    ("19", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"]),
    ("20", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)"]),
    ("21", ["(1)", "(2)"]),
    ("22", [""]),
    ("23", ["(1)", "(1)(i)", "(1)(ii)", "(2)"]),
    ("24", [""]),
    ("25", ["(1)", "(2)"]),
    ("26", ["(1)", "(2)", "(3)"]),
    ("27", [""]),
    ("28", ["(1)", "(2)", "(2)(a)"]),
    ("29", [""]),
    ("30", [""]),
    ("31", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(3)"]),
    ("32", ["(1)", "(2)"]),
    ("33", ["", "(i)", "(ii)", "(iii)", "(iii)(a)", "(iii)(b)", "(iv)", "(iv)(a)", "(iv)(b)", "(v)"])]


/-- Antiquities and Art Treasures Act, 1972: every section's subdivision paths. Source: India Code the-antiquities-and-art-treasures-act-1972. -/
def index : ActIndex := {
  id := "antiquities-and-art-treasures-act-1972", title := "Antiquities and Art Treasures Act, 1972",
  sections := s1}

theorem section_count : index.sections.length = 33 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AntiquitiesAndArtTreasuresAct1972
