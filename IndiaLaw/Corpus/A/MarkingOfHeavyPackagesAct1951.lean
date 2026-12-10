import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MarkingOfHeavyPackagesAct1951
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)"]),
    ("5", ["", "(a)", "(b)"]),
    ("6", ["(1)", "(1)(a)", "(2)"]),
    ("7", ["(1)", "(2)", "(2)(a)"]),
    ("8", ["(1)", "(2)"]),
    ("9", [""]),
    ("10", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"])]


/-- Marking of Heavy Packages Act, 1951: every section's subdivision paths. Source: India Code the-marking-of-heavy-packages-act-1951. -/
def index : ActIndex := {
  id := "marking-of-heavy-packages-act-1951", title := "Marking of Heavy Packages Act, 1951",
  sections := s1}

theorem section_count : index.sections.length = 10 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MarkingOfHeavyPackagesAct1951
