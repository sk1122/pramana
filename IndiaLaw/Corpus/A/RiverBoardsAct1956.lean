import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RiverBoardsAct1956
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("4", ["(1)", "(2)", "(3)", "(4)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["(1)", "(2)"]),
    ("12", [""]),
    ("13", ["", "(a)", "(a)(i)", "(a)(ii)", "(a)(iii)", "(a)(iv)", "(a)(v)", "(a)(vi)", "(a)(vii)", "(a)(viii)", "(b)", "(c)", "(d)", "(e)"]),
    ("14", ["(1)", "(2)", "(3)"]),
    ("15", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("16", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(g)(i)", "(g)(ii)", "(g)(iii)"]),
    ("17", [""]),
    ("18", ["(1)", "(2)"]),
    ("19", [""]),
    ("20", [""]),
    ("21", ["(1)", "(2)"]),
    ("22", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)", "(3)", "(4)", "(5)"]),
    ("23", [""]),
    ("24", [""]),
    ("25", [""]),
    ("26", [""]),
    ("27", ["(1)", "(2)", "(2)(a)"]),
    ("28", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)", "(2)(j)", "(2)(k)", "(3)"]),
    ("29", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)"])]


/-- River Boards Act, 1956: every section's subdivision paths. Source: India Code the-river-boards-act-1956. -/
def index : ActIndex := {
  id := "river-boards-act-1956", title := "River Boards Act, 1956",
  sections := s1}

theorem section_count : index.sections.length = 29 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RiverBoardsAct1956
