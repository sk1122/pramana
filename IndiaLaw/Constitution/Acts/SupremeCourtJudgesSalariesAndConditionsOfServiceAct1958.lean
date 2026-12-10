import IndiaLaw.Constitution.Index

/-! supreme-court-judges-salaries-and-conditions-of-service-act-1958: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.SupremeCourtJudgesSalariesAndConditionsOfServiceAct1958
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "2", "(a)"⟩, ⟨"coi", "126", ""⟩, "article 126"⟩,
  ⟨⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "2", "(i)(ii)"⟩, ⟨"coi", "127", ""⟩, "article 127"⟩,
  ⟨⟨"supreme-court-judges-salaries-and-conditions-of-service-act-1958", "13A", ""⟩, ⟨"coi", "124", "(3)(b)"⟩, "sub-clause (b) of clause (3) of article 124"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.SupremeCourtJudgesSalariesAndConditionsOfServiceAct1958
