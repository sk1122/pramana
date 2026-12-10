import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IndianNursingCouncilAct1947
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(d)"]),
    ("3", ["(1)", "(1)(b)", "(1)(b)(i)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(g)", "(1)(g)(i)", "(1)(h)", "(1)(i)", "(1)(j)", "(1)(k)", "(1)(l)", "(1)(m)", "(1)(n)", "(1)(o)", "(2)", "(3)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("7", ["(1)", "(2)"]),
    ("8", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)"]),
    ("9", ["(1)", "(2)", "(3)"]),
    ("10", ["(1)", "(1)(i)", "(4)"]),
    ("11", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(a)#2", "(1)(b)#2"]),
    ("12", [""]),
    ("13", ["(1)", "(2)", "(3)"]),
    ("14", ["(1)", "(1)(a)", "(2)", "(3)", "(3)(a)"]),
    ("15", ["(1)", "(2)"]),
    ("15A", ["(1)", "(2)", "(3)"]),
    ("15B", [""]),
    ("16", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1)(ff)", "(1)(g)", "(1)(h)", "(1)(i)", "(1)(j)", "(2)", "(3)", "(3)(a)", "(3)(b)", "(3)(c)", "(3)(d)", "(3)(e)", "(3)(f)", "(2)#2", "(3)#2", "(4)"])]


/-- Indian Nursing Council Act, 1947: every section's subdivision paths. Source: India Code the-indian-nursing-council-act-1947. -/
def index : ActIndex := {
  id := "indian-nursing-council-act-1947", title := "Indian Nursing Council Act, 1947",
  sections := s1}

theorem section_count : index.sections.length = 18 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["1", "10"] := by decide +kernel

end IndiaLaw.Corpus.A.IndianNursingCouncilAct1947
