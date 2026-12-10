import IndiaLaw.Corpus.R.NationalInstitutesOfDesignAct2014

namespace IndiaLaw.Corpus.R.NationalInstitutesOfDesignAct2014
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"national-institutes-of-design-act-2014", "3", "(a)"⟩, ⟨"national-institutes-of-design-act-2014", "11", "(a)"⟩, "clause (a) of section 11"⟩,
  ⟨⟨"national-institutes-of-design-act-2014", "3", "(d)"⟩, ⟨"national-institutes-of-design-act-2014", "18", ""⟩, "section 18"⟩,
  ⟨⟨"national-institutes-of-design-act-2014", "3", "(e)"⟩, ⟨"national-institutes-of-design-act-2014", "23", ""⟩, "section 23"⟩,
  ⟨⟨"national-institutes-of-design-act-2014", "3", "(f)"⟩, ⟨"national-institutes-of-design-act-2014", "11", ""⟩, "section 11"⟩,
  ⟨⟨"national-institutes-of-design-act-2014", "3", "(k)"⟩, ⟨"national-institutes-of-design-act-2014", "20", ""⟩, "section 20"⟩,
  ⟨⟨"national-institutes-of-design-act-2014", "6", "(2)"⟩, ⟨"national-institutes-of-design-act-2014", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-institutes-of-design-act-2014", "12", "(5)"⟩, ⟨"national-institutes-of-design-act-2014", "11", "(b)"⟩, "clauses (b) and (m) of section 11"⟩,
  ⟨⟨"national-institutes-of-design-act-2014", "14", "(2)"⟩, ⟨"national-institutes-of-design-act-2014", "14", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-institutes-of-design-act-2014", "19", "(2)"⟩, ⟨"national-institutes-of-design-act-2014", "1", ""⟩, "section (1)"⟩,
  ⟨⟨"national-institutes-of-design-act-2014", "24", ""⟩, ⟨"national-institutes-of-design-act-2014", "23", ""⟩, "section 23"⟩,
  ⟨⟨"national-institutes-of-design-act-2014", "26", "(2)"⟩, ⟨"national-institutes-of-design-act-2014", "26", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-institutes-of-design-act-2014", "32", "(3)"⟩, ⟨"national-institutes-of-design-act-2014", "32", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-institutes-of-design-act-2014", "34", "(a)"⟩, ⟨"national-institutes-of-design-act-2014", "24", ""⟩, "section 24"⟩,
  ⟨⟨"national-institutes-of-design-act-2014", "37", ""⟩, ⟨"right-to-information-act-2005", "2", "(h)"⟩, "clause (h) of section 2 of the Right to Information Act, 2005"⟩,
  ⟨⟨"national-institutes-of-design-act-2014", "38", "(2)(a)"⟩, ⟨"national-institutes-of-design-act-2014", "18", "(1)"⟩, "sub-section (1) of section 18"⟩,
  ⟨⟨"national-institutes-of-design-act-2014", "41", "(2)"⟩, ⟨"national-institutes-of-design-act-2014", "2", ""⟩, "sections 2, 3"⟩,
  ⟨⟨"national-institutes-of-design-act-2014", "41", "(2)"⟩, ⟨"national-institutes-of-design-act-2014", "3", ""⟩, "sections 2, 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NationalInstitutesOfDesignAct2014
