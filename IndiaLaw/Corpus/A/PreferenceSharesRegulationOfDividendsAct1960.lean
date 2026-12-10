import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PreferenceSharesRegulationOfDividendsAct1960
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("3", ["(1)", "(1)(a)", "(2)", "(3)", "(3)(a)", "(4)", "(4)(a)", "(4)(a)(i)", "(5)", "(6)"]),
    ("4", ["", "(a)"]),
    ("4A", ["", "(a)", "(a)(i)"]),
    ("5", ["(1)", "(2)"]),
    ("6", [""]),
    ("7", ["(1)", "(2)"]),
    ("8", [""]),
    ("9", ["", "(i)", "(ii)", "(iii)"])]


/-- Preference Shares Regulation of Dividends Act, 1960: every section's subdivision paths. Source: India Code the-preference-shares-regulation-of-dividends-act-1960. -/
def index : ActIndex := {
  id := "preference-shares-regulation-of-dividends-act-1960", title := "Preference Shares Regulation of Dividends Act, 1960",
  sections := s1}

theorem section_count : index.sections.length = 10 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["1"] := by decide +kernel

end IndiaLaw.Corpus.A.PreferenceSharesRegulationOfDividendsAct1960
