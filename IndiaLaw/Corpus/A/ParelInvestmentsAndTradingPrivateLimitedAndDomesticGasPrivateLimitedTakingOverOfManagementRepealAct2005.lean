import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ParelInvestmentsAndTradingPrivateLimitedAndDomesticGasPrivateLimitedTakingOverOfManagementRepealAct2005
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["(1)", "(2)", "(3)"])]


/-- Parel Investments and Trading Private Limited and Domestic Gas Private Limited Taking Over of Management Repeal Act, 2005: every section's subdivision paths. Source: India Code the-parel-investments-and-trading-private-limited-and-domestic-gas-private-limited-taking-over-of-management-repeal-act-2005. -/
def index : ActIndex := {
  id := "parel-investments-and-trading-private-limited-and-domestic-gas-private-limited-taking-over-of-management-repeal-act-2005", title := "Parel Investments and Trading Private Limited and Domestic Gas Private Limited Taking Over of Management Repeal Act, 2005",
  sections := s1}

theorem section_count : index.sections.length = 2 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ParelInvestmentsAndTradingPrivateLimitedAndDomesticGasPrivateLimitedTakingOverOfManagementRepealAct2005
