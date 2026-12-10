import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.BhopalGasLeakDisasterProcessingOfClaimsAct1985
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(b)(i)", "(b)(ii)", "(b)(iii)", "(b)(iv)", "(c)", "(d)", "(e)", "(f)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("4", [""]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(2)"]),
    ("6", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)"]),
    ("9", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(i)"]),
    ("10", ["", "(a)", "(b)"]),
    ("11", [""]),
    ("12", ["(1)", "(2)"])]


/-- Bhopal Gas Leak Disaster Processing of Claims Act, 1985: every section's subdivision paths. Source: India Code the-bhopal-gas-leak-disaster-processing-of-claims-act-1985. -/
def index : ActIndex := {
  id := "bhopal-gas-leak-disaster-processing-of-claims-act-1985", title := "Bhopal Gas Leak Disaster Processing of Claims Act, 1985",
  sections := s1}

theorem section_count : index.sections.length = 12 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.BhopalGasLeakDisasterProcessingOfClaimsAct1985
