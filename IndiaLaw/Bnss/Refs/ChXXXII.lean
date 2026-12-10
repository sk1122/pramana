import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter XXXII (21). -/
def chXXXII : List Ref := [
  ⟨⟨"bnss", 436, "(2)"⟩, ⟨"bnss", 436, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 436, "(3)"⟩, ⟨"bnss", 436, "(1)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"bnss", 436, "(3)"⟩, ⟨"bnss", 436, "(2)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"bnss", 438, "(1)/expl1"⟩, ⟨"bnss", 439, ""⟩, "section 439"⟩,
  ⟨⟨"bnss", 438, "(2)"⟩, ⟨"bnss", 438, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 439, ""⟩, ⟨"bnss", 438, ""⟩, "section 438"⟩,
  ⟨⟨"bnss", 439, ""⟩, ⟨"bnss", 226, ""⟩, "section 226"⟩,
  ⟨⟨"bnss", 439, ""⟩, ⟨"bnss", 227, "(4)"⟩, "sub-section (4) of section 227"⟩,
  ⟨⟨"bnss", 440, "(1)"⟩, ⟨"bnss", 442, "(1)"⟩, "sub-section (1) of section 442"⟩,
  ⟨⟨"bnss", 440, "(2)"⟩, ⟨"bnss", 440, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 440, "(2)"⟩, ⟨"bnss", 442, "(2)"⟩, "sub-sections (2), (3), (4) and (5) of section 442"⟩,
  ⟨⟨"bnss", 440, "(2)"⟩, ⟨"bnss", 442, "(3)"⟩, "sub-sections (2), (3), (4) and (5) of section 442"⟩,
  ⟨⟨"bnss", 440, "(2)"⟩, ⟨"bnss", 442, "(4)"⟩, "sub-sections (2), (3), (4) and (5) of section 442"⟩,
  ⟨⟨"bnss", 440, "(2)"⟩, ⟨"bnss", 442, "(5)"⟩, "sub-sections (2), (3), (4) and (5) of section 442"⟩,
  ⟨⟨"bnss", 442, "(1)"⟩, ⟨"bnss", 427, ""⟩, "sections 427, 430, 431 and 432"⟩,
  ⟨⟨"bnss", 442, "(1)"⟩, ⟨"bnss", 430, ""⟩, "sections 427, 430, 431 and 432"⟩,
  ⟨⟨"bnss", 442, "(1)"⟩, ⟨"bnss", 431, ""⟩, "sections 427, 430, 431 and 432"⟩,
  ⟨⟨"bnss", 442, "(1)"⟩, ⟨"bnss", 432, ""⟩, "sections 427, 430, 431 and 432"⟩,
  ⟨⟨"bnss", 442, "(1)"⟩, ⟨"bnss", 344, ""⟩, "section 344"⟩,
  ⟨⟨"bnss", 442, "(1)"⟩, ⟨"bnss", 433, ""⟩, "section 433"⟩,
  ⟨⟨"bnss", 445, ""⟩, ⟨"bnss", 429, ""⟩, "section 429"⟩]

theorem chXXXII_resolve : chXXXII.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
