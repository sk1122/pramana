import IndiaLaw.Constitution.Index

/-! maintenance-and-welfare-of-parents-and-senior-citizens-act-2007: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.MaintenanceAndWelfareOfParentsAndSeniorCitizensAct2007
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"maintenance-and-welfare-of-parents-and-senior-citizens-act-2007", "2", "(i)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.MaintenanceAndWelfareOfParentsAndSeniorCitizensAct2007
