import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DadraAndNagarHaveliAct1961
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(b)(i)", "(2)(b)(ii)", "(3)"]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", ["(1)", "(2)"]),
    ("14", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"])]


/-- Dadra and Nagar Haveli Act, 1961: every section's subdivision paths. Source: India Code the-dadra-and-nagar-haveli-act-1961. -/
def index : ActIndex := {
  id := "dadra-and-nagar-haveli-act-1961", title := "Dadra and Nagar Haveli Act, 1961",
  sections := s1}

theorem section_count : index.sections.length = 14 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DadraAndNagarHaveliAct1961
