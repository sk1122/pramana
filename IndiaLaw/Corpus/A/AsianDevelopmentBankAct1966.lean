import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AsianDevelopmentBankAct1966
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("4", [""]),
    ("5", ["(1)", "(1)(a)", "(2)"]),
    ("6", [""]),
    ("7", ["", "(i)", "(ii)", "(i)#2", "(ii)#2", "(i)#3", "(i)#4"])]


/-- Asian Development Bank Act, 1966: every section's subdivision paths. Source: India Code the-asian-development-bank-act-1966. -/
def index : ActIndex := {
  id := "asian-development-bank-act-1966", title := "Asian Development Bank Act, 1966",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AsianDevelopmentBankAct1966
