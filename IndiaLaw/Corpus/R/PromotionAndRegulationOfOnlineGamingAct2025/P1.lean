import IndiaLaw.Corpus.R.PromotionAndRegulationOfOnlineGamingAct2025

namespace IndiaLaw.Corpus.R.PromotionAndRegulationOfOnlineGamingAct2025
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "2", "(1)(b)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "8", ""⟩, "section 8"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "2", "(1)(c)(iii)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "3", ""⟩, "section 3"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "3", "(2)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "4", "(2)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "9", "(1)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "5", ""⟩, "section 5"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "9", "(2)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "6", ""⟩, "section 6"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "9", "(3)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "7", ""⟩, "section 7"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "9", "(4)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "9", "(1)"⟩, "sub-section (1) or sub-section (3)"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "9", "(4)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "9", "(3)"⟩, "sub-section (1) or sub-section (3)"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "9", "(5)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "9", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "10", ""⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "5", ""⟩, "section 5 and section 7"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "10", ""⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "7", ""⟩, "section 5 and section 7"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "11", "(2)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "11", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "11", "(3)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "11", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "12", "(1)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "8", "(3)"⟩, "sub-section (3) of section 8"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "12", "(2)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "12", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "14", ""⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "5", ""⟩, "section 5, section 6 and section 7"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "14", ""⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "6", ""⟩, "section 5, section 6 and section 7"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "14", ""⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "7", ""⟩, "section 5, section 6 and section 7"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "14", ""⟩, ⟨"information-technology-act-2000", "69A", ""⟩, "section 69A of the Information Technology Act, 2000"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "16", "(1)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "15", ""⟩, "section 15"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "16", "(2)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "16", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "19", "(2)(c)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "8", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 8"⟩,
  ⟨⟨"promotion-and-regulation-of-online-gaming-act-2025", "20", "(2)"⟩, ⟨"promotion-and-regulation-of-online-gaming-act-2025", "20", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PromotionAndRegulationOfOnlineGamingAct2025
