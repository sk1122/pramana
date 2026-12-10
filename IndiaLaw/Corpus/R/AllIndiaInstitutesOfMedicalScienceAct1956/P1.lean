import IndiaLaw.Corpus.R.AllIndiaInstitutesOfMedicalScienceAct1956

namespace IndiaLaw.Corpus.R.AllIndiaInstitutesOfMedicalScienceAct1956
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "2", "(a)"⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "27A", ""⟩, "section 27A"⟩,
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "2", "(aa)(i)"⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "3", "(1)"⟩, "sub-section (1) of section 3"⟩,
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "2", "(aa)(i)"⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "12", ""⟩, "section 12"⟩,
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "2", "(ab)"⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "16", ""⟩, "section 16"⟩,
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "2", "(c)"⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "3", ""⟩, "section 3"⟩,
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "2", "(g)"⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "27A", ""⟩, "section 27A"⟩,
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "5", "(1)"⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "5", ""⟩, "section 5"⟩,
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "5", "(3)"⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "3", "(1)"⟩, "sub-section (1) of section 3"⟩,
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "12", "(2)"⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "27A", ""⟩, "section 27A"⟩,
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "12", "(3)"⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "12", "(1)"⟩, "sub-sections (1) and (2)"⟩,
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "12", "(3)"⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "12", "(2)"⟩, "sub-sections (1) and (2)"⟩,
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "14", ""⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "13", ""⟩, "section 13"⟩,
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "14", "(k)"⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "13", ""⟩, "section 13"⟩,
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "16", "(3)"⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "14", ""⟩, "section 14"⟩,
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "27B", "(1)(e)"⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "10", "(1)"⟩, "sub-section (1) of section 10"⟩,
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "27C", ""⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "27A", ""⟩, "section 27A"⟩,
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "28", "(2)(a)"⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "4", "(f)"⟩, "clause (f) of section 4"⟩,
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "28", "(2)(aa)"⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "8", ""⟩, "section 8"⟩,
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "28", "(2)(b)"⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "10", "(5)"⟩, "sub-section (5) of section 10"⟩,
  ⟨⟨"all-india-institutes-of-medical-science-act-1956", "29", "(2)"⟩, ⟨"all-india-institutes-of-medical-science-act-1956", "29", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.AllIndiaInstitutesOfMedicalScienceAct1956
