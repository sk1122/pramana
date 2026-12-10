import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CentralBoardsOfRevenueAct1963
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(b)(i)", "(b)(ii)", "(b)(iii)", "(b)(iv)", "(b)(v)", "(b)(vi)", "(b)(x)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)", "(3)", "(3)(a)"]),
    ("6", ["(1)", "(1)(a)", "(2)", "(3)", "(3)(a)"]),
    ("7", ["(1)", "(2)"]),
    ("8", ["(1)", "(2)"])]


/-- Central Boards of Revenue Act, 1963: every section's subdivision paths. Source: India Code the-central-boards-of-revenue-act-1963. -/
def index : ActIndex := {
  id := "central-boards-of-revenue-act-1963", title := "Central Boards of Revenue Act, 1963",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CentralBoardsOfRevenueAct1963
