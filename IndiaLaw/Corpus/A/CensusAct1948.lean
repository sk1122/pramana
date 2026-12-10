import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CensusAct1948
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", [""]),
    ("4", ["(1)", "(2)", "(3)", "(4)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(1)(a)", "(2)"]),
    ("8", ["", "(a)", "(1)", "(1)(a)", "(2)", "(3)", "(1)#2", "(1)(i)", "(1)(ii)", "(2)#2", "(1)#3", "(2)#3", "(1)#4", "(2)#4", "(3)#2"]),
    ("9", ["(1)", "(2)"]),
    ("10", ["(1)", "(2)"]),
    ("11", ["(1)", "(1)(a)", "(2)"]),
    ("12", ["", "(a)", "(a)(i)"]),
    ("13", [""]),
    ("13A", ["(1)", "(2)"]),
    ("14", [""]),
    ("15", [""]),
    ("15A", [""]),
    ("15B", [""]),
    ("16", [""]),
    ("17", [""]),
    ("17A", [""]),
    ("18", ["(1)", "(2)", "(3)"])]


/-- Census Act, 1948: every section's subdivision paths. Source: India Code the-census-act-1948. -/
def index : ActIndex := {
  id := "census-act-1948", title := "Census Act, 1948",
  sections := s1}

theorem section_count : index.sections.length = 22 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CensusAct1948
