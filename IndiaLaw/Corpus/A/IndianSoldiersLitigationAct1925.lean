import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndianSoldiersLitigationAct1925
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(e)"]),
    ("3", ["", "(a)", "(b)", "(b)(i)"]),
    ("4", ["(1)", "(2)", "(3)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(1)(a)", "(2)"]),
    ("8", [""]),
    ("9", ["", "(a)"]),
    ("10", ["(1)", "(2)", "(3)", "(4)"]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)"]),
    ("14", ["(1)"])]


/-- Indian Soldiers Litigation Act, 1925: every section's subdivision paths. Source: India Code the-indian-soldiers-litigation-act-1925. -/
def index : ActIndex := {
  id := "indian-soldiers-litigation-act-1925", title := "Indian Soldiers Litigation Act, 1925",
  sections := s1}

theorem section_count : index.sections.length = 14 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["1"] := by decide +kernel

end IndiaLaw.Corpus.A.IndianSoldiersLitigationAct1925
