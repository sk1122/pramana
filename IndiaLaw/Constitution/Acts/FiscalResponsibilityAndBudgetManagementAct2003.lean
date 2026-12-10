import IndiaLaw.Constitution.Index

/-! fiscal-responsibility-and-budget-management-act-2003: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.FiscalResponsibilityAndBudgetManagementAct2003
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"fiscal-responsibility-and-budget-management-act-2003", "7", "(2)/proviso"⟩, ⟨"coi", "112", "(3)"⟩, "clause (3) of article 112"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.FiscalResponsibilityAndBudgetManagementAct2003
