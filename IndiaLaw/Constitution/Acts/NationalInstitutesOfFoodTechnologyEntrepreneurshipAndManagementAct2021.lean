import IndiaLaw.Constitution.Index

/-! national-institutes-of-food-technology-entrepreneurship-and-management-act-2021: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.NationalInstitutesOfFoodTechnologyEntrepreneurshipAndManagementAct2021
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"national-institutes-of-food-technology-entrepreneurship-and-management-act-2021", "27", "(2)/proviso"⟩, ⟨"coi", "32", ""⟩, "articles 32 and 226"⟩,
  ⟨⟨"national-institutes-of-food-technology-entrepreneurship-and-management-act-2021", "27", "(2)/proviso"⟩, ⟨"coi", "226", ""⟩, "articles 32 and 226"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.NationalInstitutesOfFoodTechnologyEntrepreneurshipAndManagementAct2021
