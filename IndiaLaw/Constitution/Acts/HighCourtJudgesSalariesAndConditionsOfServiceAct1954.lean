import IndiaLaw.Constitution.Index

/-! high-court-judges-salaries-and-conditions-of-service-act-1954: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.HighCourtJudgesSalariesAndConditionsOfServiceAct1954
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"high-court-judges-salaries-and-conditions-of-service-act-1954", "2", "(1)(a)"⟩, ⟨"coi", "223", ""⟩, "article 223"⟩,
  ⟨⟨"high-court-judges-salaries-and-conditions-of-service-act-1954", "2", "(1)(b)"⟩, ⟨"coi", "224", "(2)"⟩, "clause (2) of article 224"⟩,
  ⟨⟨"high-court-judges-salaries-and-conditions-of-service-act-1954", "2", "(1)(c)(v)"⟩, ⟨"coi", "127", ""⟩, "article 127"⟩,
  ⟨⟨"high-court-judges-salaries-and-conditions-of-service-act-1954", "2", "(1)(d)"⟩, ⟨"coi", "224", "(1)"⟩, "clause (1) of article 224"⟩,
  ⟨⟨"high-court-judges-salaries-and-conditions-of-service-act-1954", "14A", ""⟩, ⟨"coi", "217", "(2)(b)"⟩, "sub-clause (b) of clause (2) of article 217"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.HighCourtJudgesSalariesAndConditionsOfServiceAct1954
