import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.LotteriesRegulationAct1998
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", [""]),
    ("4", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)", "(k)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["(1)", "(2)", "(3)"]),
    ("8", [""]),
    ("9", ["(1)", "(2)", "(2)(a)"]),
    ("10", [""]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)"]),
    ("13", ["(1)", "(2)"])]


/-- Lotteries Regulation Act, 1998: every section's subdivision paths. Source: India Code the-lotteries-regulation-act-1998. -/
def index : ActIndex := {
  id := "lotteries-regulation-act-1998", title := "Lotteries Regulation Act, 1998",
  sections := s1}

theorem section_count : index.sections.length = 13 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.LotteriesRegulationAct1998
