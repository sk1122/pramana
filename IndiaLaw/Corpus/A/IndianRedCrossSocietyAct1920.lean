import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndianRedCrossSocietyAct1920
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)"]),
    ("2", [""]),
    ("3", [""]),
    ("4", [""]),
    ("4A", [""]),
    ("4B", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("4C", ["(1)", "(2)", "(3)"]),
    ("4D", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(d)(i)", "(1)(d)(ii)", "(2)", "(2)(a)", "(2)(b)", "(3)"]),
    ("4E", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(2)(b)", "(3)"]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(2)"]),
    ("6", ["", "(a)", "(b)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["", "(a)", "(b)", "(1)", "(3)", "(4)"]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(2)#2", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)", "(10)", "(11)"])]


/-- Indian Red Cross Society Act, 1920: every section's subdivision paths. Source: India Code the-indian-red-cross-society-act-1920. -/
def index : ActIndex := {
  id := "indian-red-cross-society-act-1920", title := "Indian Red Cross Society Act, 1920",
  sections := s1}

theorem section_count : index.sections.length = 20 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["9"] := by decide +kernel

end IndiaLaw.Corpus.A.IndianRedCrossSocietyAct1920
