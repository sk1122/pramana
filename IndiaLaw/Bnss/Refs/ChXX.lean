import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter XX (19). -/
def chXX : List Ref := [
  ⟨⟨"bnss", 261, ""⟩, ⟨"bnss", 230, ""⟩, "section 230"⟩,
  ⟨⟨"bnss", 262, "(1)"⟩, ⟨"bnss", 230, ""⟩, "section 230"⟩,
  ⟨⟨"bnss", 262, "(2)"⟩, ⟨"bnss", 193, ""⟩, "section 193"⟩,
  ⟨⟨"bnss", 265, "(1)"⟩, ⟨"bnss", 264, ""⟩, "section 264"⟩,
  ⟨⟨"bnss", 266, "(3)"⟩, ⟨"bnss", 266, "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bnss", 268, "(1)"⟩, ⟨"bnss", 267, ""⟩, "section 267"⟩,
  ⟨⟨"bnss", 269, "(4)"⟩, ⟨"bnss", 269, "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"bnss", 269, "(7)"⟩, ⟨"bnss", 269, "(5)"⟩, "sub-sections (5) and (6)"⟩,
  ⟨⟨"bnss", 269, "(7)"⟩, ⟨"bnss", 269, "(6)"⟩, "sub-sections (5) and (6)"⟩,
  ⟨⟨"bnss", 270, ""⟩, ⟨"bnss", 266, ""⟩, "section 266"⟩,
  ⟨⟨"bnss", 271, "(2)"⟩, ⟨"bnss", 364, ""⟩, "section 364 or section 401"⟩,
  ⟨⟨"bnss", 271, "(2)"⟩, ⟨"bnss", 401, ""⟩, "section 364 or section 401"⟩,
  ⟨⟨"bnss", 271, "(3)"⟩, ⟨"bnss", 234, "(7)"⟩, "sub-section (7) of section 234"⟩,
  ⟨⟨"bnss", 271, "(3)/proviso"⟩, ⟨"bnss", 271, "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bnss", 273, "(3)"⟩, ⟨"bnss", 273, "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bnss", 273, "(4)"⟩, ⟨"bnss", 273, "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"bnss", 273, "(4)"⟩, ⟨"bns", 8, "(6)"⟩, "sub-section (6) of section 8 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 273, "(6)"⟩, ⟨"bnss", 273, "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bnss", 273, "(7)"⟩, ⟨"bnss", 273, "(6)"⟩, "sub-section (6)"⟩]

theorem chXX_resolve : chXX.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
