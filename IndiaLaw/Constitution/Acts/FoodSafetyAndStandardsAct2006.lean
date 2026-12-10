import IndiaLaw.Constitution.Index

/-! food-safety-and-standards-act-2006: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.FoodSafetyAndStandardsAct2006
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"food-safety-and-standards-act-2006", "3", "(1)(zv)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.FoodSafetyAndStandardsAct2006
