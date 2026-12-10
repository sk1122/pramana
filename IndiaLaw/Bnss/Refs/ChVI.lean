import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter VI (40). -/
def chVI : List Ref := [
  ⟨⟨"bnss", 67, ""⟩, ⟨"bnss", 64, ""⟩, "section 64, section 65 or section 66"⟩,
  ⟨⟨"bnss", 67, ""⟩, ⟨"bnss", 65, ""⟩, "section 64, section 65 or section 66"⟩,
  ⟨⟨"bnss", 67, ""⟩, ⟨"bnss", 66, ""⟩, "section 64, section 65 or section 66"⟩,
  ⟨⟨"bnss", 68, "(1)"⟩, ⟨"bnss", 64, ""⟩, "section 64"⟩,
  ⟨⟨"bnss", 70, "(1)"⟩, ⟨"bnss", 64, ""⟩, "section 64 or section 66"⟩,
  ⟨⟨"bnss", 70, "(1)"⟩, ⟨"bnss", 66, ""⟩, "section 64 or section 66"⟩,
  ⟨⟨"bnss", 70, "(3)"⟩, ⟨"bnss", 64, ""⟩, "sections 64 to 71"⟩,
  ⟨⟨"bnss", 70, "(3)"⟩, ⟨"bnss", 65, ""⟩, "sections 64 to 71"⟩,
  ⟨⟨"bnss", 70, "(3)"⟩, ⟨"bnss", 66, ""⟩, "sections 64 to 71"⟩,
  ⟨⟨"bnss", 70, "(3)"⟩, ⟨"bnss", 67, ""⟩, "sections 64 to 71"⟩,
  ⟨⟨"bnss", 70, "(3)"⟩, ⟨"bnss", 68, ""⟩, "sections 64 to 71"⟩,
  ⟨⟨"bnss", 70, "(3)"⟩, ⟨"bnss", 69, ""⟩, "sections 64 to 71"⟩,
  ⟨⟨"bnss", 70, "(3)"⟩, ⟨"bnss", 70, ""⟩, "sections 64 to 71"⟩,
  ⟨⟨"bnss", 70, "(3)"⟩, ⟨"bnss", 71, ""⟩, "sections 64 to 71"⟩,
  ⟨⟨"bnss", 71, "(2)"⟩, ⟨"bnss", 70, "(3)"⟩, "sub-section (3) of section 70"⟩,
  ⟨⟨"bnss", 75, "(3)"⟩, ⟨"bnss", 73, ""⟩, "section 73"⟩,
  ⟨⟨"bnss", 78, ""⟩, ⟨"bnss", 73, ""⟩, "section 73"⟩,
  ⟨⟨"bnss", 80, "(2)"⟩, ⟨"bnss", 80, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 80, "(2)"⟩, ⟨"bnss", 83, ""⟩, "section 83"⟩,
  ⟨⟨"bnss", 82, "(1)"⟩, ⟨"bnss", 73, ""⟩, "section 73"⟩,
  ⟨⟨"bnss", 82, "(2)"⟩, ⟨"bnss", 82, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 83, "(1)/proviso"⟩, ⟨"bnss", 73, ""⟩, "section 73"⟩,
  ⟨⟨"bnss", 83, "(1)/proviso/proviso"⟩, ⟨"bnss", 480, ""⟩, "section 480"⟩,
  ⟨⟨"bnss", 83, "(1)/proviso/proviso"⟩, ⟨"bnss", 80, "(2)"⟩, "sub-section (2) of section 80"⟩,
  ⟨⟨"bnss", 83, "(2)"⟩, ⟨"bnss", 73, ""⟩, "section 73"⟩,
  ⟨⟨"bnss", 84, "(3)"⟩, ⟨"bnss", 84, "(2)(i)"⟩, "clause (i) of sub-section (2)"⟩,
  ⟨⟨"bnss", 84, "(4)"⟩, ⟨"bnss", 84, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 84, "(5)"⟩, ⟨"bnss", 84, "(2)"⟩, "sub-sections (2) and (3)"⟩,
  ⟨⟨"bnss", 84, "(5)"⟩, ⟨"bnss", 84, "(3)"⟩, "sub-sections (2) and (3)"⟩,
  ⟨⟨"bnss", 84, "(5)"⟩, ⟨"bnss", 84, "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"bnss", 84, "(5)"⟩, ⟨"bnss", 84, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 85, "(1)"⟩, ⟨"bnss", 84, ""⟩, "section 84"⟩,
  ⟨⟨"bnss", 87, "(1)"⟩, ⟨"bnss", 85, ""⟩, "section 85"⟩,
  ⟨⟨"bnss", 87, "(1)"⟩, ⟨"bnss", 85, ""⟩, "section 85"⟩,
  ⟨⟨"bnss", 87, "(2)"⟩, ⟨"bnss", 87, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 87, "(2)"⟩, ⟨"bnss", 85, "(2)"⟩, "sub-section (2) of section 85"⟩,
  ⟨⟨"bnss", 87, "(4)"⟩, ⟨"bnss", 87, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 88, "(2)"⟩, ⟨"bnss", 87, ""⟩, "section 87"⟩,
  ⟨⟨"bnss", 88, "(3)"⟩, ⟨"bnss", 88, "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bnss", 89, ""⟩, ⟨"bnss", 88, "(3)"⟩, "sub-section (3) of section 88"⟩]

theorem chVI_resolve : chVI.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
