import IndiaLaw.Constitution.Index

/-! black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.BlackMoneyUndisclosedForeignIncomeAndAssetsAndImpositionOfTaxAct2015
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "37", ""⟩, ⟨"coi", "258", "(1)"⟩, "clause (1) of article 258"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.BlackMoneyUndisclosedForeignIncomeAndAssetsAndImpositionOfTaxAct2015
