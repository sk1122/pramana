import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter II (24). -/
def chII : List Ref := [
  ⟨⟨"bnss", 12, "(1)"⟩, ⟨"bnss", 9, ""⟩, "section 9"⟩,
  ⟨⟨"bnss", 12, "(1)"⟩, ⟨"bnss", 11, ""⟩, "section 11"⟩,
  ⟨⟨"bnss", 12, "(3)"⟩, ⟨"bnss", 9, ""⟩, "section 9 or section 11"⟩,
  ⟨⟨"bnss", 12, "(3)"⟩, ⟨"bnss", 11, ""⟩, "section 9 or section 11"⟩,
  ⟨⟨"bnss", 14, "(5)"⟩, ⟨"bnss", 14, "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"bnss", 18, "(5)"⟩, ⟨"bnss", 18, "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"bnss", 18, "(6)"⟩, ⟨"bnss", 18, "(5)"⟩, "sub-section (5)"⟩,
  ⟨⟨"bnss", 18, "(6)/proviso"⟩, ⟨"bnss", 18, "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"bnss", 18, "(7)"⟩, ⟨"bnss", 18, "(1)"⟩, "sub-section (1) or sub-section (2) or sub-section (3) or sub-section (6)"⟩,
  ⟨⟨"bnss", 18, "(7)"⟩, ⟨"bnss", 18, "(2)"⟩, "sub-section (1) or sub-section (2) or sub-section (3) or sub-section (6)"⟩,
  ⟨⟨"bnss", 18, "(7)"⟩, ⟨"bnss", 18, "(3)"⟩, "sub-section (1) or sub-section (2) or sub-section (3) or sub-section (6)"⟩,
  ⟨⟨"bnss", 18, "(7)"⟩, ⟨"bnss", 18, "(6)"⟩, "sub-section (1) or sub-section (2) or sub-section (3) or sub-section (6)"⟩,
  ⟨⟨"bnss", 18, "(9)"⟩, ⟨"bnss", 18, "(7)"⟩, "sub-section (7) and sub-section (8)"⟩,
  ⟨⟨"bnss", 18, "(9)"⟩, ⟨"bnss", 18, "(8)"⟩, "sub-section (7) and sub-section (8)"⟩,
  ⟨⟨"bnss", 19, "(3)"⟩, ⟨"bnss", 19, "(1)"⟩, "sub-sections (1) and (2)"⟩,
  ⟨⟨"bnss", 19, "(3)"⟩, ⟨"bnss", 19, "(2)"⟩, "sub-sections (1) and (2)"⟩,
  ⟨⟨"bnss", 20, "(5)"⟩, ⟨"bnss", 18, "(1)"⟩, "sub-section (1) or sub-section (8) of section 18"⟩,
  ⟨⟨"bnss", 20, "(5)"⟩, ⟨"bnss", 18, "(8)"⟩, "sub-section (1) or sub-section (8) of section 18"⟩,
  ⟨⟨"bnss", 20, "(6)"⟩, ⟨"bnss", 18, "(3)"⟩, "sub-section (3) or sub-section (8) of section 18"⟩,
  ⟨⟨"bnss", 20, "(6)"⟩, ⟨"bnss", 18, "(8)"⟩, "sub-section (3) or sub-section (8) of section 18"⟩,
  ⟨⟨"bnss", 20, "(6)"⟩, ⟨"bnss", 19, "(1)"⟩, "sub-section (1) of section 19"⟩,
  ⟨⟨"bnss", 20, "(10)"⟩, ⟨"bnss", 20, "(7)"⟩, "sub-sections (7), (8) and (9)"⟩,
  ⟨⟨"bnss", 20, "(10)"⟩, ⟨"bnss", 20, "(8)"⟩, "sub-sections (7), (8) and (9)"⟩,
  ⟨⟨"bnss", 20, "(10)"⟩, ⟨"bnss", 20, "(9)"⟩, "sub-sections (7), (8) and (9)"⟩]

theorem chII_resolve : chII.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
