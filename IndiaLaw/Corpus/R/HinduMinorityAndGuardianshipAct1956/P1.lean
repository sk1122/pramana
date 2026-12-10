import IndiaLaw.Corpus.R.HinduMinorityAndGuardianshipAct1956

namespace IndiaLaw.Corpus.R.HinduMinorityAndGuardianshipAct1956
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"hindu-minority-and-guardianship-act-1956", "3", "(2)"⟩, ⟨"hindu-minority-and-guardianship-act-1956", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"hindu-minority-and-guardianship-act-1956", "3", "(2A)"⟩, ⟨"hindu-minority-and-guardianship-act-1956", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"hindu-minority-and-guardianship-act-1956", "4", "(c)"⟩, ⟨"hindu-minority-and-guardianship-act-1956", "6", ""⟩, "section 6"⟩,
  ⟨⟨"hindu-minority-and-guardianship-act-1956", "8", "(3)"⟩, ⟨"hindu-minority-and-guardianship-act-1956", "8", "(1)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"hindu-minority-and-guardianship-act-1956", "8", "(3)"⟩, ⟨"hindu-minority-and-guardianship-act-1956", "8", "(2)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"hindu-minority-and-guardianship-act-1956", "8", "(4)"⟩, ⟨"hindu-minority-and-guardianship-act-1956", "8", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"hindu-minority-and-guardianship-act-1956", "8", "(5)"⟩, ⟨"hindu-minority-and-guardianship-act-1956", "8", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"hindu-minority-and-guardianship-act-1956", "8", "(5)(b)"⟩, ⟨"hindu-minority-and-guardianship-act-1956", "8", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"hindu-minority-and-guardianship-act-1956", "8", "(6)"⟩, ⟨"guardians-and-wards-act-1890", "4A", ""⟩, "section 4A of the Guardians and Wards Act, 1890"⟩,
  ⟨⟨"hindu-minority-and-guardianship-act-1956", "9", "(1)"⟩, ⟨"hindu-minority-and-guardianship-act-1956", "12", ""⟩, "section 12"⟩,
  ⟨⟨"hindu-minority-and-guardianship-act-1956", "9", "(2)"⟩, ⟨"hindu-minority-and-guardianship-act-1956", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"hindu-minority-and-guardianship-act-1956", "9", "(3)"⟩, ⟨"hindu-minority-and-guardianship-act-1956", "12", ""⟩, "section 12"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.HinduMinorityAndGuardianshipAct1956
