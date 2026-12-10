import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.GoaDamanAndDiuExtensionOfTheCodeOfCivilProcedureAndTheArbitrationActAct1965
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", [""]),
    ("4", ["(1)", "(1)(a)", "(2)"]),
    ("5", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(b)", "(2)"]),
    ("6", [""]),
    ("7", ["", "(i)", "(ii)", "(iii)"])]


/-- Goa Daman and Diu Extension of the Code of Civil Procedure and the Arbitration Act Act, 1965: every section's subdivision paths. Source: India Code the-goa-daman-and-diu-extension-of-the-code-of-civil-procedure-and-the-arbitration-act-act-1965. -/
def index : ActIndex := {
  id := "goa-daman-and-diu-extension-of-the-code-of-civil-procedure-and-the-arbitration-act-act-1965", title := "Goa Daman and Diu Extension of the Code of Civil Procedure and the Arbitration Act Act, 1965",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.GoaDamanAndDiuExtensionOfTheCodeOfCivilProcedureAndTheArbitrationActAct1965
