import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter XIX (15). -/
def chXIX : List Ref := [
  ⟨⟨"bnss", 249, ""⟩, ⟨"bnss", 232, ""⟩, "section 232"⟩,
  ⟨⟨"bnss", 250, "(1)"⟩, ⟨"bnss", 232, ""⟩, "section 232"⟩,
  ⟨⟨"bnss", 251, "(2)"⟩, ⟨"bnss", 251, "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"bnss", 253, ""⟩, ⟨"bnss", 252, ""⟩, "section 252"⟩,
  ⟨⟨"bnss", 256, "(1)"⟩, ⟨"bnss", 255, ""⟩, "section 255"⟩,
  ⟨⟨"bnss", 258, "(2)"⟩, ⟨"bnss", 401, ""⟩, "section 401"⟩,
  ⟨⟨"bnss", 259, ""⟩, ⟨"bnss", 234, "(7)"⟩, "sub-section (7) of section 234"⟩,
  ⟨⟨"bnss", 259, ""⟩, ⟨"bnss", 252, ""⟩, "section 252 or section 258"⟩,
  ⟨⟨"bnss", 259, ""⟩, ⟨"bnss", 258, ""⟩, "section 252 or section 258"⟩,
  ⟨⟨"bnss", 259, "/proviso"⟩, ⟨"bnss", 252, ""⟩, "section 252 or section 258"⟩,
  ⟨⟨"bnss", 259, "/proviso"⟩, ⟨"bnss", 258, ""⟩, "section 252 or section 258"⟩,
  ⟨⟨"bnss", 260, "(1)"⟩, ⟨"bnss", 222, "(2)"⟩, "sub-section (2) of section 222"⟩,
  ⟨⟨"bnss", 260, "(5)"⟩, ⟨"bnss", 260, "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"bnss", 260, "(6)"⟩, ⟨"bnss", 260, "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"bnss", 260, "(7)"⟩, ⟨"bnss", 260, "(4)"⟩, "sub-section (4)"⟩]

theorem chXIX_resolve : chXIX.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
