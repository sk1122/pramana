import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CriminalProcedureIdentificationAct2022
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(a)(ii)", "(1)(b)", "(1)(c)", "(1)(d)", "(1)(e)", "(2)"]),
    ("3", ["", "(a)"]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("5", [""]),
    ("6", ["(1)", "(2)"]),
    ("7", [""]),
    ("8", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)", "(4)"]),
    ("9", ["(1)", "(2)"]),
    ("10", ["(1)", "(2)", "(3)", "(3)(i)", "(3)(ii)", "(3)(iii)", "(3)(iv)"])]


/-- Criminal Procedure Identification Act, 2022: every section's subdivision paths. Source: India Code the-criminal-procedure-identification-act-2022. -/
def index : ActIndex := {
  id := "criminal-procedure-identification-act-2022", title := "Criminal Procedure Identification Act, 2022",
  sections := s1}

theorem section_count : index.sections.length = 10 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CriminalProcedureIdentificationAct2022
