import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SalaryAllowancesAndPensionOfMembersOfParliamentAct1954
open IndiaLaw.Corpus


/-- Salary Allowances and Pension of Members of Parliament Act, 1954: every section's subdivision paths. Source: India Code the-salary-allowances-and-pension-of-members-of-parliament-act-1954. -/
def index : ActIndex := {
  id := "salary-allowances-and-pension-of-members-of-parliament-act-1954", title := "Salary Allowances and Pension of Members of Parliament Act, 1954",
  sections := []}

theorem section_count : index.sections.length = 0 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.SalaryAllowancesAndPensionOfMembersOfParliamentAct1954
