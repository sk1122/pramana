import IndiaLaw.Constitution.Index

/-! delhi-sales-tax-act-1975: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.DelhiSalesTaxAct1975
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"delhi-sales-tax-act-1975", "2", "(a)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.DelhiSalesTaxAct1975
