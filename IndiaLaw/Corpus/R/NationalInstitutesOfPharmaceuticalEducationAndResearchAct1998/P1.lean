import IndiaLaw.Corpus.R.NationalInstitutesOfPharmaceuticalEducationAndResearchAct1998

namespace IndiaLaw.Corpus.R.NationalInstitutesOfPharmaceuticalEducationAndResearchAct1998
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "2", "(2)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "4", "(2A)"⟩, "sub-section (2A) of section 4"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "3", "(b)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "4", "(3)"⟩, "sub-section (3) of section 4"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "3", "(c)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "4", "(3)(a)"⟩, "clause (a) of sub-section (3) of section (4)"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "3", "(ca)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "30A", "(1)"⟩, "sub-section (1) of section 30A"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "3", "(d)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "17", ""⟩, "section 17"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "3", "(e)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "16", ""⟩, "section 16"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "3", "(f)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "21", ""⟩, "section 21"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "3", "(ga)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "30A", "(2)"⟩, "sub-section (2) of section 30A"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "3", "(h)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "13", ""⟩, "section 13"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "4", "(3)(h)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "4", "(3)(f)"⟩, "clauses (f), (g) and (h)"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "4", "(3)(h)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "4", "(3)(g)"⟩, "clauses (f), (g) and (h)"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "4", "(3)(h)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "4", "(3)(h)"⟩, "clauses (f), (g) and (h)"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "8", "(2)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "8", "(4)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "4", "(2)"⟩, "sub-section (2) of section 4"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "22", ""⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "21", ""⟩, "section 21"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "30", "(3)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "30", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "30B", "(3)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "30A", "(2)(j)"⟩, "clause (j) of sub-section (2) of section 30A"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "30C", "(2)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "30C", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "33", "(b)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "33", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "33", "(b)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "22", ""⟩, "section 22"⟩,
  ⟨⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "35", "(b)"⟩, ⟨"national-institutes-of-pharmaceutical-education-and-research-act-1998", "2", ""⟩, "sections 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NationalInstitutesOfPharmaceuticalEducationAndResearchAct1998
