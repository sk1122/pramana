import IndiaLaw.Constitution.Index

/-! central-educational-institutions-reservation-in-teachers-cadre-act-2019: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.CentralEducationalInstitutionsReservationInTeachersCadreAct2019
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "2", "(e)"⟩, ⟨"coi", "15", "(6)"⟩, "clause (6) of article 15"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "2", "(g)"⟩, ⟨"coi", "30", "(1)"⟩, "clause (1) of article 30"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "2", "(i)"⟩, ⟨"coi", "341", ""⟩, "article 341"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "2", "(j)"⟩, ⟨"coi", "342", ""⟩, "article 342"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "2", "(k)"⟩, ⟨"coi", "342A", ""⟩, "article 342A"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.CentralEducationalInstitutionsReservationInTeachersCadreAct2019
