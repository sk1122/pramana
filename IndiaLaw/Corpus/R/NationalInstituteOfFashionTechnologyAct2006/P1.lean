import IndiaLaw.Corpus.R.NationalInstituteOfFashionTechnologyAct2006

namespace IndiaLaw.Corpus.R.NationalInstituteOfFashionTechnologyAct2006
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"national-institute-of-fashion-technology-act-2006", "2", "(a)"⟩, ⟨"national-institute-of-fashion-technology-act-2006", "3", "(1)"⟩, "sub-section (1) of section 3"⟩,
  ⟨⟨"national-institute-of-fashion-technology-act-2006", "2", "(b)"⟩, ⟨"national-institute-of-fashion-technology-act-2006", "3", "(3)"⟩, "sub-section (3) of section 3"⟩,
  ⟨⟨"national-institute-of-fashion-technology-act-2006", "2", "(c)"⟩, ⟨"national-institute-of-fashion-technology-act-2006", "3", "(3)(a)"⟩, "clause (a) of sub-section (3) of section 3"⟩,
  ⟨⟨"national-institute-of-fashion-technology-act-2006", "2", "(d)"⟩, ⟨"national-institute-of-fashion-technology-act-2006", "15", ""⟩, "section 15"⟩,
  ⟨⟨"national-institute-of-fashion-technology-act-2006", "2", "(f)"⟩, ⟨"national-institute-of-fashion-technology-act-2006", "19", ""⟩, "section 19"⟩,
  ⟨⟨"national-institute-of-fashion-technology-act-2006", "2", "(g)"⟩, ⟨"national-institute-of-fashion-technology-act-2006", "3", "(1)"⟩, "sub-section (1) of section 3"⟩,
  ⟨⟨"national-institute-of-fashion-technology-act-2006", "2", "(i)"⟩, ⟨"national-institute-of-fashion-technology-act-2006", "12", ""⟩, "section 12"⟩,
  ⟨⟨"national-institute-of-fashion-technology-act-2006", "7", "(2)"⟩, ⟨"national-institute-of-fashion-technology-act-2006", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-institute-of-fashion-technology-act-2006", "7", "(4)"⟩, ⟨"national-institute-of-fashion-technology-act-2006", "3", "(2)"⟩, "sub-section (2) of section 3"⟩,
  ⟨⟨"national-institute-of-fashion-technology-act-2006", "7", "(9)"⟩, ⟨"national-institute-of-fashion-technology-act-2006", "7", "(7)"⟩, "sub-section (7) or sub-section (8)"⟩,
  ⟨⟨"national-institute-of-fashion-technology-act-2006", "7", "(9)"⟩, ⟨"national-institute-of-fashion-technology-act-2006", "7", "(8)"⟩, "sub-section (7) or sub-section (8)"⟩,
  ⟨⟨"national-institute-of-fashion-technology-act-2006", "20", ""⟩, ⟨"national-institute-of-fashion-technology-act-2006", "19", ""⟩, "section 19"⟩,
  ⟨⟨"national-institute-of-fashion-technology-act-2006", "28", "(3)"⟩, ⟨"national-institute-of-fashion-technology-act-2006", "28", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"national-institute-of-fashion-technology-act-2006", "30", "(a)"⟩, ⟨"national-institute-of-fashion-technology-act-2006", "20", ""⟩, "section 20"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NationalInstituteOfFashionTechnologyAct2006
