import IndiaLaw.Corpus.R.NationalInstitutesOfTechnologyScienceEducationAndResearchAct2007

namespace IndiaLaw.Corpus.R.NationalInstitutesOfTechnologyScienceEducationAndResearchAct2007
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "3", "(c)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "30", "(1)"⟩, "sub-section (1) of section 30"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "6", "(2)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "12", "(c)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "11", "(f)"⟩, "clause (f) of section 11"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "12", "(c)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "11A", "(h)"⟩, "clause (h) of section 11A"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "12", "(d)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "11", ""⟩, "section 11 or section 11A"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "12", "(d)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "11A", ""⟩, "section 11 or section 11A"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "12", "(f)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "11", "(b)"⟩, "clauses (b) and (f) of section 11"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "12", "(f)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "11", "(f)"⟩, "clauses (b) and (f) of section 11"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "12", "(f)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "11A", "(c)"⟩, "clauses (c) and (h) of section 11A"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "12", "(f)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "11A", "(h)"⟩, "clauses (c) and (h) of section 11A"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "13", "(2)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "13", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "29", "(3)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "29", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "31", "(1)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "30", "(2)(j)"⟩, "clause (j) of sub-section (2) of section 30"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "32", "(2)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "32", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "34", "(2)(a)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "31", "(5)"⟩, "sub-section (5) of section 31"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "34", "(2)(a)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "33", "(4)"⟩, "sub-section (4) of section 33"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "37", "(d)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "25", ""⟩, "sections 25 and 27"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "37", "(d)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "27", ""⟩, "sections 25 and 27"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "37", "(h)"⟩, ⟨"national-institutes-of-technology-science-education-and-research-act-2007", "3", ""⟩, "sections 3"⟩,
  ⟨⟨"national-institutes-of-technology-science-education-and-research-act-2007", "37", "(h)"⟩, ⟨"university-grants-commission-act-1956", "3", ""⟩, "section 3 of the University Grants Commission Act, 1956"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NationalInstitutesOfTechnologyScienceEducationAndResearchAct2007
