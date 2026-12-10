import IndiaLaw.Corpus.R.NationalJudicialAppointmentsCommissionAct2014

namespace IndiaLaw.Corpus.R.NationalJudicialAppointmentsCommissionAct2014
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"national-judicial-appointments-commission-act-2014", "6", "(4)"⟩, ⟨"national-judicial-appointments-commission-act-2014", "6", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"national-judicial-appointments-commission-act-2014", "6", "(4)"⟩, ⟨"national-judicial-appointments-commission-act-2014", "6", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"national-judicial-appointments-commission-act-2014", "6", "(5)"⟩, ⟨"national-judicial-appointments-commission-act-2014", "6", "(2)"⟩, "sub-sections (2) and (3)"⟩,
  ⟨⟨"national-judicial-appointments-commission-act-2014", "6", "(5)"⟩, ⟨"national-judicial-appointments-commission-act-2014", "6", "(3)"⟩, "sub-sections (2) and (3)"⟩,
  ⟨⟨"national-judicial-appointments-commission-act-2014", "7", ""⟩, ⟨"national-judicial-appointments-commission-act-2014", "5", ""⟩, "sections 5 or 6"⟩,
  ⟨⟨"national-judicial-appointments-commission-act-2014", "7", ""⟩, ⟨"national-judicial-appointments-commission-act-2014", "6", ""⟩, "sections 5 or 6"⟩,
  ⟨⟨"national-judicial-appointments-commission-act-2014", "8", "(2)"⟩, ⟨"national-judicial-appointments-commission-act-2014", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-judicial-appointments-commission-act-2014", "11", "(2)(b)"⟩, ⟨"national-judicial-appointments-commission-act-2014", "8", "(2)"⟩, "sub-section (2) of section 8"⟩,
  ⟨⟨"national-judicial-appointments-commission-act-2014", "12", "(2)(a)"⟩, ⟨"national-judicial-appointments-commission-act-2014", "5", "(2)"⟩, "sub-section (2) of section 5"⟩,
  ⟨⟨"national-judicial-appointments-commission-act-2014", "12", "(2)(b)"⟩, ⟨"national-judicial-appointments-commission-act-2014", "5", "(3)"⟩, "sub-section (3) of section 5"⟩,
  ⟨⟨"national-judicial-appointments-commission-act-2014", "12", "(2)(c)"⟩, ⟨"national-judicial-appointments-commission-act-2014", "3", ""⟩, "section (3) of section 6"⟩,
  ⟨⟨"national-judicial-appointments-commission-act-2014", "12", "(2)(d)"⟩, ⟨"national-judicial-appointments-commission-act-2014", "4", ""⟩, "section (4) of section 6"⟩,
  ⟨⟨"national-judicial-appointments-commission-act-2014", "12", "(2)(e)"⟩, ⟨"national-judicial-appointments-commission-act-2014", "6", "(7)"⟩, "sub-section (7) of section 6"⟩,
  ⟨⟨"national-judicial-appointments-commission-act-2014", "12", "(2)(f)"⟩, ⟨"national-judicial-appointments-commission-act-2014", "6", "(8)"⟩, "sub-section (8) of section 6"⟩,
  ⟨⟨"national-judicial-appointments-commission-act-2014", "12", "(2)(g)"⟩, ⟨"national-judicial-appointments-commission-act-2014", "9", ""⟩, "section 9"⟩,
  ⟨⟨"national-judicial-appointments-commission-act-2014", "12", "(2)(h)"⟩, ⟨"national-judicial-appointments-commission-act-2014", "1", ""⟩, "section (1) of section 10"⟩,
  ⟨⟨"national-judicial-appointments-commission-act-2014", "12", "(2)(i)"⟩, ⟨"national-judicial-appointments-commission-act-2014", "10", "(2)"⟩, "sub-section (2) of section 10"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NationalJudicialAppointmentsCommissionAct2014
