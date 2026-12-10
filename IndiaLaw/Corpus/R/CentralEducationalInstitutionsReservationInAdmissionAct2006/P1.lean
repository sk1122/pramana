import IndiaLaw.Corpus.R.CentralEducationalInstitutionsReservationInAdmissionAct2006

namespace IndiaLaw.Corpus.R.CentralEducationalInstitutionsReservationInAdmissionAct2006
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"central-educational-institutions-reservation-in-admission-act-2006", "2", "(d)(iii)"⟩, ⟨"university-grants-commission-act-1956", "3", ""⟩, "section 3 of the University Grants Commission Act, 1956"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-admission-act-2006", "2", "(d)(iv)"⟩, ⟨"central-educational-institutions-reservation-in-admission-act-2006", "2", "(i)"⟩, "clause (i) or clause (ii)"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-admission-act-2006", "2", "(d)(iv)"⟩, ⟨"central-educational-institutions-reservation-in-admission-act-2006", "2", "(d)(ii)"⟩, "clause (i) or clause (ii)"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-admission-act-2006", "2", "(d)(iv)"⟩, ⟨"central-educational-institutions-reservation-in-admission-act-2006", "2", "(d)(iii)"⟩, "clause (iii)"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-admission-act-2006", "3", "(iii)"⟩, ⟨"central-educational-institutions-reservation-in-admission-act-2006", "3", "(i)"⟩, "clause (i)"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-admission-act-2006", "3", "(iii)"⟩, ⟨"central-educational-institutions-reservation-in-admission-act-2006", "3", "(ii)"⟩, "clause (ii)"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-admission-act-2006", "3", "(iii)(a)"⟩, ⟨"central-educational-institutions-reservation-in-admission-act-2006", "3", "(iii)"⟩, "clause (iii)"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-admission-act-2006", "3", "(iii)(a)"⟩, ⟨"central-educational-institutions-reservation-in-admission-act-2006", "3", "(i)"⟩, "clauses (i) and (ii)"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-admission-act-2006", "3", "(iii)(a)"⟩, ⟨"central-educational-institutions-reservation-in-admission-act-2006", "3", "(ii)"⟩, "clauses (i) and (ii)"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-admission-act-2006", "3", "(iii)(b)"⟩, ⟨"central-educational-institutions-reservation-in-admission-act-2006", "3", "(iii)"⟩, "clause (iii)"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-admission-act-2006", "4", ""⟩, ⟨"central-educational-institutions-reservation-in-admission-act-2006", "3", ""⟩, "section 3"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-admission-act-2006", "5", "(1)"⟩, ⟨"central-educational-institutions-reservation-in-admission-act-2006", "3", "(iii)"⟩, "clause (iii) of section 3"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-admission-act-2006", "5", "(2)"⟩, ⟨"central-educational-institutions-reservation-in-admission-act-2006", "3", "(iii)"⟩, "clause (iii) of section 3"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-admission-act-2006", "6", ""⟩, ⟨"central-educational-institutions-reservation-in-admission-act-2006", "3", ""⟩, "sections 3, 4 and 5"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-admission-act-2006", "6", ""⟩, ⟨"central-educational-institutions-reservation-in-admission-act-2006", "4", ""⟩, "sections 3, 4 and 5"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-admission-act-2006", "6", ""⟩, ⟨"central-educational-institutions-reservation-in-admission-act-2006", "5", ""⟩, "sections 3, 4 and 5"⟩,
  ⟨⟨"central-educational-institutions-reservation-in-admission-act-2006", "7", ""⟩, ⟨"central-educational-institutions-reservation-in-admission-act-2006", "4", ""⟩, "section 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CentralEducationalInstitutionsReservationInAdmissionAct2006
