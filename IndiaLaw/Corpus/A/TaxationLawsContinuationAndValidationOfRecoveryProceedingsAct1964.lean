import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.TaxationLawsContinuationAndValidationOfRecoveryProceedingsAct1964
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(a)(i)", "(a)(ii)", "(a)(iii)", "(b)", "(c)", "(d)", "(e)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(1)(b)(i)", "(1)(b)(ii)", "(1)(b)(iii)", "(1)(c)", "(2)", "(3)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(2)"])]


/-- Taxation Laws Continuation and Validation of Recovery Proceedings Act, 1964: every section's subdivision paths. Source: India Code the-taxation-laws-continuation-and-validation-of-recovery-proceedings-act-1964. -/
def index : ActIndex := {
  id := "taxation-laws-continuation-and-validation-of-recovery-proceedings-act-1964", title := "Taxation Laws Continuation and Validation of Recovery Proceedings Act, 1964",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.TaxationLawsContinuationAndValidationOfRecoveryProceedingsAct1964
