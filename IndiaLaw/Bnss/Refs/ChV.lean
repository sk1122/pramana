import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter V (24). -/
def chV : List Ref := [
  ⟨⟨"bnss", 35, "(1)(i)"⟩, ⟨"bnss", 394, "(5)"⟩, "sub-section (5) of section 394"⟩,
  ⟨⟨"bnss", 35, "(2)"⟩, ⟨"bnss", 39, ""⟩, "section 39"⟩,
  ⟨⟨"bnss", 35, "(3)"⟩, ⟨"bnss", 35, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 40, "(2)"⟩, ⟨"bnss", 35, "(1)"⟩, "sub-section (1) of section 35"⟩,
  ⟨⟨"bnss", 40, "(3)"⟩, ⟨"bnss", 39, ""⟩, "section 39"⟩,
  ⟨⟨"bnss", 42, "(1)"⟩, ⟨"bnss", 35, ""⟩, "section 35 and sections 39 to 41"⟩,
  ⟨⟨"bnss", 42, "(1)"⟩, ⟨"bnss", 39, ""⟩, "section 35 and sections 39 to 41"⟩,
  ⟨⟨"bnss", 42, "(1)"⟩, ⟨"bnss", 40, ""⟩, "section 35 and sections 39 to 41"⟩,
  ⟨⟨"bnss", 42, "(1)"⟩, ⟨"bnss", 41, ""⟩, "section 35 and sections 39 to 41"⟩,
  ⟨⟨"bnss", 42, "(2)"⟩, ⟨"bnss", 42, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 44, "(2)"⟩, ⟨"bnss", 44, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 48, "(2)"⟩, ⟨"bnss", 48, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 48, "(4)"⟩, ⟨"bnss", 48, "(2)"⟩, "sub-section (2) and sub-section (3)"⟩,
  ⟨⟨"bnss", 48, "(4)"⟩, ⟨"bnss", 48, "(3)"⟩, "sub-section (2) and sub-section (3)"⟩,
  ⟨⟨"bnss", 51, "(3)/expl1"⟩, ⟨"bnss", 52, ""⟩, "sections 52 and 53"⟩,
  ⟨⟨"bnss", 51, "(3)/expl1"⟩, ⟨"bnss", 53, ""⟩, "sections 52 and 53"⟩,
  ⟨⟨"bnss", 52, "(5)"⟩, ⟨"bnss", 193, ""⟩, "section 193"⟩,
  ⟨⟨"bnss", 52, "(5)"⟩, ⟨"bnss", 193, "(6)(a)"⟩, "clause (a) of sub-section (6) of that section"⟩,
  ⟨⟨"bnss", 53, "(3)"⟩, ⟨"bnss", 53, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 55, "(2)"⟩, ⟨"bnss", 55, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 55, "(2)"⟩, ⟨"bnss", 35, ""⟩, "section 35"⟩,
  ⟨⟨"bnss", 58, ""⟩, ⟨"bnss", 187, ""⟩, "section 187"⟩,
  ⟨⟨"bnss", 61, "(2)"⟩, ⟨"bnss", 44, ""⟩, "section 44"⟩,
  ⟨⟨"bnss", 61, "(2)"⟩, ⟨"bnss", 61, "(1)"⟩, "sub-section (1)"⟩]

theorem chV_resolve : chV.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
