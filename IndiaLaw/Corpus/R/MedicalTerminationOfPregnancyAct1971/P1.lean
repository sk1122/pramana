import IndiaLaw.Corpus.R.MedicalTerminationOfPregnancyAct1971

namespace IndiaLaw.Corpus.R.MedicalTerminationOfPregnancyAct1971
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"medical-termination-of-pregnancy-act-1971", "3", "(2)(a)(i)"⟩, ⟨"medical-termination-of-pregnancy-act-1971", "3", "(2)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"medical-termination-of-pregnancy-act-1971", "3", "(2B)"⟩, ⟨"medical-termination-of-pregnancy-act-1971", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"medical-termination-of-pregnancy-act-1971", "3", "(3)"⟩, ⟨"medical-termination-of-pregnancy-act-1971", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"medical-termination-of-pregnancy-act-1971", "5", "(1)"⟩, ⟨"medical-termination-of-pregnancy-act-1971", "4", ""⟩, "section 4"⟩,
  ⟨⟨"medical-termination-of-pregnancy-act-1971", "5", "(1)"⟩, ⟨"medical-termination-of-pregnancy-act-1971", "3", "(2)"⟩, "sub-section (2) of section 3"⟩,
  ⟨⟨"medical-termination-of-pregnancy-act-1971", "5", "(3)"⟩, ⟨"medical-termination-of-pregnancy-act-1971", "4", ""⟩, "section 4"⟩,
  ⟨⟨"medical-termination-of-pregnancy-act-1971", "5", "(4)"⟩, ⟨"medical-termination-of-pregnancy-act-1971", "2", "(d)"⟩, "clause (d) of section 2"⟩,
  ⟨⟨"medical-termination-of-pregnancy-act-1971", "5A", "(2)"⟩, ⟨"medical-termination-of-pregnancy-act-1971", "5A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"medical-termination-of-pregnancy-act-1971", "6", "(2)(ab)"⟩, ⟨"medical-termination-of-pregnancy-act-1971", "3", "(2A)"⟩, "sub-section (2A) of section 3"⟩,
  ⟨⟨"medical-termination-of-pregnancy-act-1971", "6", "(2)(ac)"⟩, ⟨"medical-termination-of-pregnancy-act-1971", "3", "(2C)"⟩, "sub-section (2C) of section 3"⟩,
  ⟨⟨"medical-termination-of-pregnancy-act-1971", "7", "(1)(a)"⟩, ⟨"medical-termination-of-pregnancy-act-1971", "3", "(2)"⟩, "sub-section (2) of section 3"⟩,
  ⟨⟨"medical-termination-of-pregnancy-act-1971", "7", "(2)"⟩, ⟨"medical-termination-of-pregnancy-act-1971", "7", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"medical-termination-of-pregnancy-act-1971", "7", "(3)"⟩, ⟨"medical-termination-of-pregnancy-act-1971", "7", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.MedicalTerminationOfPregnancyAct1971
