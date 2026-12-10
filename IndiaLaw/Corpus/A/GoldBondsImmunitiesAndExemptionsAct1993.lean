import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.GoldBondsImmunitiesAndExemptionsAct1993
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(b)(i)", "(c)"]),
    ("3", ["(1)", "(2)"]),
    ("4", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("5", ["", "(a)", "(a)(i)", "(a)(ii)", "(b)"]),
    ("6", ["(1)", "(2)"])]


/-- Gold Bonds Immunities and Exemptions Act, 1993: every section's subdivision paths. Source: India Code the-gold-bonds-immunities-and-exemptions-act-1993. -/
def index : ActIndex := {
  id := "gold-bonds-immunities-and-exemptions-act-1993", title := "Gold Bonds Immunities and Exemptions Act, 1993",
  sections := s1}

theorem section_count : index.sections.length = 6 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.GoldBondsImmunitiesAndExemptionsAct1993
