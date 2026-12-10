import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RemittancesOfForeignExchangeAndInvestmentInForeignExchangeBondsImmunitiesAndExemptionsAct1991
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(b)", "(3)"]),
    ("4", ["", "(a)", "(b)"]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(1)(b)(i)", "(1)(c)", "(1)(d)", "(2)"]),
    ("6", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(2)(i)"]),
    ("7", ["", "(a)", "(b)", "(c)", "(a)#2", "(b)#2"])]


/-- Remittances of Foreign Exchange and Investment in Foreign Exchange Bonds Immunities and Exemptions Act, 1991: every section's subdivision paths. Source: India Code the-remittances-of-foreign-exchange-and-investment-in-foreign-exchange-bonds-immunities-and-exemptions-act-1991. -/
def index : ActIndex := {
  id := "remittances-of-foreign-exchange-and-investment-in-foreign-exchange-bonds-immunities-and-exemptions-act-1991", title := "Remittances of Foreign Exchange and Investment in Foreign Exchange Bonds Immunities and Exemptions Act, 1991",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.RemittancesOfForeignExchangeAndInvestmentInForeignExchangeBondsImmunitiesAndExemptionsAct1991
