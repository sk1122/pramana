import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.AfricanDevelopmentBankAct1983
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(1)#2", "(2)"]),
    ("2", ["", "(a)", "(b)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("4", [""]),
    ("5", ["(1)", "(1)(a)", "(2)"]),
    ("6", [""]),
    ("7", ["", "(a)", "(a)(i)", "(a)(ii)", "(a)(i)#2", "(a)(i)#3"])]


/-- African Development Bank Act, 1983: every section's subdivision paths. Source: India Code the-african-development-bank-act-1983. -/
def index : ActIndex := {
  id := "african-development-bank-act-1983", title := "African Development Bank Act, 1983",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.AfricanDevelopmentBankAct1983
