import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SuppressionOfUnlawfulActsAgainstSafetyOfCivilAviationAct1982
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(1)(a)", "(1)(b)", "(1)(bb)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)", "(2)(a)", "(2)(b)"]),
    ("3", ["(1)", "(1)(a)", "(2)"]),
    ("3A", ["(1)", "(1)(a)", "(2)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)", "(2)(a)", "(2)(b)"]),
    ("5A", ["(1)", "(2)"]),
    ("5B", ["(1)", "(2)"]),
    ("5C", ["(1)", "(1)(a)", "(1)(b)", "(1)(b)(i)", "(1)(c)", "(1)(d)", "(2)"]),
    ("5D", [""]),
    ("6", ["(1)", "(2)"]),
    ("6A", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("7", [""]),
    ("8", [""]),
    ("9", [""]),
    ("9A", ["", "(a)"]),
    ("10", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(a)(ii)", "(2)(a)(iii)", "(2)(a)(iv)", "(2)(a)(v)"])]


/-- Suppression of Unlawful Acts Against Safety of Civil Aviation Act, 1982: every section's subdivision paths. Source: India Code the-suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982. -/
def index : ActIndex := {
  id := "suppression-of-unlawful-acts-against-safety-of-civil-aviation-act-1982", title := "Suppression of Unlawful Acts Against Safety of Civil Aviation Act, 1982",
  sections := s1}

theorem section_count : index.sections.length = 17 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SuppressionOfUnlawfulActsAgainstSafetyOfCivilAviationAct1982
