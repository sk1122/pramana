import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SpecialCourtTrialOfOffencesRelatingToTransactionsInSecuritiesAct1992
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(c)(i)", "(c)(ii)", "(d)"]),
    ("3", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)"]),
    ("5A", [""]),
    ("6", [""]),
    ("7", [""]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(3)", "(4)"]),
    ("9A", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(5)(c)", "(5)(d)", "(5)(e)", "(5)(f)", "(5)(g)", "(5)(h)"]),
    ("9B", ["(1)", "(2)"]),
    ("10", ["(1)", "(2)", "(3)"]),
    ("11", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)"]),
    ("11A", ["", "(a)", "(b)"]),
    ("12", ["(1)", "(2)"]),
    ("13", [""]),
    ("14", ["(1)", "(2)"]),
    ("15", ["(1)", "(2)"])]


/-- Special Court Trial of Offences Relating to Transactions in Securities Act, 1992: every section's subdivision paths. Source: India Code the-special-court-trial-of-offences-relating-to-transactions-in-securities-act-1992. -/
def index : ActIndex := {
  id := "special-court-trial-of-offences-relating-to-transactions-in-securities-act-1992", title := "Special Court Trial of Offences Relating to Transactions in Securities Act, 1992",
  sections := s1}

theorem section_count : index.sections.length = 19 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SpecialCourtTrialOfOffencesRelatingToTransactionsInSecuritiesAct1992
