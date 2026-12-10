import IndiaLaw.Corpus.R.CentralEducationalInstitutionsReservationInTeachersCadreAct2019

namespace IndiaLaw.Corpus.R.CentralEducationalInstitutionsReservationInTeachersCadreAct2019
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "2", "(c)(iii)"⟩, ⟨"university-grants-commission-act-1956", "3", ""⟩, "section 3 of the University Grants Commission Act, 1956"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "2", "(c)(iv)"⟩, ⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "2", "(i)"⟩, "sub-clause (i) or sub-clause (ii)"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "2", "(c)(iv)"⟩, ⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "2", "(c)(ii)"⟩, "sub-clause (i) or sub-clause (ii)"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "2", "(c)(iv)"⟩, ⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "2", "(c)(iii)"⟩, "sub-clause (iii)"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "4", "(1)"⟩, ⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "3", ""⟩, "section 3"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "4", "(2)"⟩, ⟨"central-educational-institutions-reservation-in-teachers-cadre-act-2019", "4", "(1)(a)"⟩, "clause (a) of sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CentralEducationalInstitutionsReservationInTeachersCadreAct2019
