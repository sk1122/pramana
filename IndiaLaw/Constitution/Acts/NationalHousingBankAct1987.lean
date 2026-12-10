import IndiaLaw.Constitution.Index

/-! national-housing-bank-act-1987: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.NationalHousingBankAct1987
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"national-housing-bank-act-1987", "36Y", ""⟩, ⟨"coi", "226", ""⟩, "articles 226 and 227"⟩,
  ⟨⟨"national-housing-bank-act-1987", "36Y", ""⟩, ⟨"coi", "227", ""⟩, "articles 226 and 227"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.NationalHousingBankAct1987
