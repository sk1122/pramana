import IndiaLaw.Constitution.Index

/-! compensatory-afforestation-fund-act-2016: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.CompensatoryAfforestationFundAct2016
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"compensatory-afforestation-fund-act-2016", "32", "(1)"⟩, ⟨"coi", "266", ""⟩, "articles 266 and 283"⟩,
  ⟨⟨"compensatory-afforestation-fund-act-2016", "32", "(1)"⟩, ⟨"coi", "283", ""⟩, "articles 266 and 283"⟩,
  ⟨⟨"compensatory-afforestation-fund-act-2016", "32", "(3)"⟩, ⟨"coi", "266", ""⟩, "articles 266 and 283"⟩,
  ⟨⟨"compensatory-afforestation-fund-act-2016", "32", "(3)"⟩, ⟨"coi", "283", ""⟩, "articles 266 and 283"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.CompensatoryAfforestationFundAct2016
