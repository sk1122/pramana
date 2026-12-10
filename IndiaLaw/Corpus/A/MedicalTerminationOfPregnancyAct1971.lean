import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.MedicalTerminationOfPregnancyAct1971
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(aa)", "(b)", "(c)", "(d)"]),
    ("3", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(2A)", "(2B)", "(2C)", "(2D)", "(2D)(a)", "(2D)(b)", "(2D)(c)", "(3)"]),
    ("4", ["", "(a)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)"]),
    ("5A", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)", "(2)(a)", "(2)(ab)", "(2)(ac)", "(3)"]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(2A)", "(3)"]),
    ("8", [""]),
    ("9", ["(a)", "(b)", "(c)", "(d)", "(e)"])]


/-- Medical Termination of Pregnancy Act, 1971: every section's subdivision paths. Source: India Code the-medical-termination-of-pregnancy-act-1971. -/
def index : ActIndex := {
  id := "medical-termination-of-pregnancy-act-1971", title := "Medical Termination of Pregnancy Act, 1971",
  sections := s1}

theorem section_count : index.sections.length = 10 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.MedicalTerminationOfPregnancyAct1971
