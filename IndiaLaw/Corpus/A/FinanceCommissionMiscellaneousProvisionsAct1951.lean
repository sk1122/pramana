import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.FinanceCommissionMiscellaneousProvisionsAct1951
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", [""]),
    ("3", ["", "(a)"]),
    ("4", [""]),
    ("5", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)"]),
    ("8", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"])]


/-- Finance Commission Miscellaneous Provisions Act, 1951: every section's subdivision paths. Source: India Code the-finance-commission-miscellaneous-provisions-act-1951. -/
def index : ActIndex := {
  id := "finance-commission-miscellaneous-provisions-act-1951", title := "Finance Commission Miscellaneous Provisions Act, 1951",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.FinanceCommissionMiscellaneousProvisionsAct1951
