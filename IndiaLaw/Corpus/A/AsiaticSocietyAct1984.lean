import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AsiaticSocietyAct1984
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", [""]),
    ("3", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(3)", "(4)"]),
    ("6", [""]),
    ("7", ["", "(a)"]),
    ("8", ["(1)", "(2)", "(3)", "(4)"]),
    ("9", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)"]),
    ("10", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("11", [""]),
    ("12", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("13", ["(1)", "(1)(i)", "(2)", "(3)", "(3)(a)", "(3)(a)(i)", "(3)(a)(ii)", "(3)(b)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)", "(2)(i)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(2)(v)", "(3)"])]


/-- Asiatic Society Act, 1984: every section's subdivision paths. Source: India Code the-asiatic-society-act-1984. -/
def index : ActIndex := {
  id := "asiatic-society-act-1984", title := "Asiatic Society Act, 1984",
  sections := s1}

theorem section_count : index.sections.length = 15 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AsiaticSocietyAct1984
