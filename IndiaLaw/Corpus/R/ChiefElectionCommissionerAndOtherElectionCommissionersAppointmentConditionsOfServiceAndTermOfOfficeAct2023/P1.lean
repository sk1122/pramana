import IndiaLaw.Corpus.R.ChiefElectionCommissionerAndOtherElectionCommissionersAppointmentConditionsOfServiceAndTermOfOfficeAct2023

namespace IndiaLaw.Corpus.R.ChiefElectionCommissionerAndOtherElectionCommissionersAppointmentConditionsOfServiceAndTermOfOfficeAct2023
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"chief-election-commissioner-and-other-election-commissioners-appointment-conditions-of-service-and-term-of-office-act-2023", "12", "(1)"⟩, ⟨"chief-election-commissioner-and-other-election-commissioners-appointment-conditions-of-service-and-term-of-office-act-2023", "13", ""⟩, "section 13"⟩,
  ⟨⟨"chief-election-commissioner-and-other-election-commissioners-appointment-conditions-of-service-and-term-of-office-act-2023", "13", "(3)(a)"⟩, ⟨"chief-election-commissioner-and-other-election-commissioners-appointment-conditions-of-service-and-term-of-office-act-2023", "9", ""⟩, "section 9"⟩,
  ⟨⟨"chief-election-commissioner-and-other-election-commissioners-appointment-conditions-of-service-and-term-of-office-act-2023", "19", "(2)"⟩, ⟨"chief-election-commissioner-and-other-election-commissioners-appointment-conditions-of-service-and-term-of-office-act-2023", "19", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"chief-election-commissioner-and-other-election-commissioners-appointment-conditions-of-service-and-term-of-office-act-2023", "21", "(3)"⟩, ⟨"chief-election-commissioner-and-other-election-commissioners-appointment-conditions-of-service-and-term-of-office-act-2023", "21", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"chief-election-commissioner-and-other-election-commissioners-appointment-conditions-of-service-and-term-of-office-act-2023", "21", "(3)"⟩, ⟨"general-clauses-act-1897", "6", ""⟩, "section 6 of the General Clauses Act, 1897"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ChiefElectionCommissionerAndOtherElectionCommissionersAppointmentConditionsOfServiceAndTermOfOfficeAct2023
