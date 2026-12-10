import IndiaLaw.Corpus.R.FootwearDesignAndDevelopmentInstituteAct2017

namespace IndiaLaw.Corpus.R.FootwearDesignAndDevelopmentInstituteAct2017
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"footwear-design-and-development-institute-act-2017", "3", "(a)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "4", "(3)(a)"⟩, "clause (a) of sub-section (3) of section 4"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "3", "(d)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "18", ""⟩, "section 18"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "3", "(e)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "21", ""⟩, "section 21"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "3", "(f)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "4", "(3)"⟩, "sub-section (3) of section 4"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "3", "(g)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "4", "(1)"⟩, "sub-section (1) of section 4"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "3", "(j)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "16", ""⟩, "section 16"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "3", "(o)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "17", ""⟩, "section 17"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "3", "(p)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "13", ""⟩, "section 13"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "8", "(2)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "8", "(4)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "4", "(2)"⟩, "sub-section (2) of section 4"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "8", "(8)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "8", "(7)"⟩, "sub-section (7)"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "14", "(2)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "14", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "22", ""⟩, ⟨"footwear-design-and-development-institute-act-2017", "21", ""⟩, "section 21"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "30", "(3)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "30", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "32", "(a)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "22", ""⟩, "section 22"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "34", ""⟩, ⟨"right-to-information-act-2005", "2", "(h)"⟩, "clause (h) of section 2 of the Right to Information Act, 2005"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "35", "(2)(b)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "16", "(1)"⟩, "sub-section (1) of section 16"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "35", "(2)(b)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "17", "(1)"⟩, "sub-section (1) of section 17"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "35", "(2)(b)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "18", "(1)"⟩, "sub-section (1) of section 18"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "35", "(2)(c)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "23", "(1)"⟩, "sub-section (1) of section 23"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "37", "(b)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "7", "(iii)"⟩, "clause (iii) of section 7"⟩,
  ⟨⟨"footwear-design-and-development-institute-act-2017", "39", "(2)"⟩, ⟨"footwear-design-and-development-institute-act-2017", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.FootwearDesignAndDevelopmentInstituteAct2017
