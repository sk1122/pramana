import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PrizeChitsAndMoneyCirculationSchemesBanningAct1978
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(e)(i)", "(e)(ii)", "(f)"]),
    ("3", [""]),
    ("4", [""]),
    ("5", ["", "(a)", "(a)(i)"]),
    ("6", ["(1)", "(2)", "(2)(a)"]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(3)"]),
    ("8", [""]),
    ("9", [""]),
    ("10", [""]),
    ("11", ["", "(a)"]),
    ("12", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("13", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)"]),
    ("14", ["(1)", "(2)"])]


/-- Prize Chits and Money Circulation Schemes Banning Act, 1978: every section's subdivision paths. Source: India Code the-prize-chits-and-money-circulation-schemes-banning-act-1978. -/
def index : ActIndex := {
  id := "prize-chits-and-money-circulation-schemes-banning-act-1978", title := "Prize Chits and Money Circulation Schemes Banning Act, 1978",
  sections := s1}

theorem section_count : index.sections.length = 14 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PrizeChitsAndMoneyCirculationSchemesBanningAct1978
