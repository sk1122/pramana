import IndiaLaw.Constitution.Index

/-! national-food-security-act-2013: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.NationalFoodSecurityAct2013
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"national-food-security-act-2013", "2", "(22)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.NationalFoodSecurityAct2013
