import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter XXXVI (32). -/
def chXXXVI : List Ref := [
  ⟨⟨"bnss", 497, "(2)"⟩, ⟨"bnss", 497, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 497, "(3)"⟩, ⟨"bnss", 497, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 497, "(4)"⟩, ⟨"bnss", 497, "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bnss", 497, "(4)"⟩, ⟨"bnss", 497, "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"bnss", 497, "(5)"⟩, ⟨"bnss", 497, "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bnss", 497, "(5)"⟩, ⟨"bnss", 497, "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"bnss", 498, "(2)"⟩, ⟨"bnss", 498, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 498, "(2)"⟩, ⟨"bnss", 498, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 498, "(3)"⟩, ⟨"bnss", 498, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 498, "(3)"⟩, ⟨"bnss", 503, ""⟩, "sections 503, 504 and 505"⟩,
  ⟨⟨"bnss", 498, "(3)"⟩, ⟨"bnss", 504, ""⟩, "sections 503, 504 and 505"⟩,
  ⟨⟨"bnss", 498, "(3)"⟩, ⟨"bnss", 505, ""⟩, "sections 503, 504 and 505"⟩,
  ⟨⟨"bnss", 498, "(4)"⟩, ⟨"bnss", 498, "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bnss", 498, "(4)"⟩, ⟨"bnss", 498, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 500, "(1)"⟩, ⟨"bnss", 498, ""⟩, "section 498 or section 499"⟩,
  ⟨⟨"bnss", 500, "(1)"⟩, ⟨"bnss", 499, ""⟩, "section 498 or section 499"⟩,
  ⟨⟨"bnss", 500, "(3)"⟩, ⟨"bnss", 500, "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bnss", 500, "(3)"⟩, ⟨"bnss", 500, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 501, "(1)"⟩, ⟨"bns", 294, ""⟩, "section 294, section 295"⟩,
  ⟨⟨"bnss", 501, "(1)"⟩, ⟨"bns", 295, ""⟩, "section 294, section 295"⟩,
  ⟨⟨"bnss", 501, "(1)"⟩, ⟨"bns", 356, "(3)"⟩, "sub-sections (3) and (4) of section 356 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 501, "(1)"⟩, ⟨"bns", 356, "(4)"⟩, "sub-sections (3) and (4) of section 356 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 501, "(2)"⟩, ⟨"bns", 274, ""⟩, "section 274, section 275, section 276 or section 277 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 501, "(2)"⟩, ⟨"bns", 275, ""⟩, "section 274, section 275, section 276 or section 277 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 501, "(2)"⟩, ⟨"bns", 276, ""⟩, "section 274, section 275, section 276 or section 277 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 501, "(2)"⟩, ⟨"bns", 277, ""⟩, "section 274, section 275, section 276 or section 277 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 502, "(2)"⟩, ⟨"bnss", 502, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 502, "(3)"⟩, ⟨"bnss", 502, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 502, "(3)"⟩, ⟨"bnss", 500, ""⟩, "section 500"⟩,
  ⟨⟨"bnss", 502, "(3)"⟩, ⟨"bnss", 499, ""⟩, "section 499"⟩,
  ⟨⟨"bnss", 505, ""⟩, ⟨"bnss", 503, ""⟩, "sections 503 and 504"⟩,
  ⟨⟨"bnss", 505, ""⟩, ⟨"bnss", 504, ""⟩, "sections 503 and 504"⟩]

theorem chXXXVI_resolve : chXXXVI.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
