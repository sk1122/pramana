import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter XXI (9). -/
def chXXI : List Ref := [
  ⟨⟨"bnss", 276, "(1)"⟩, ⟨"bnss", 229, ""⟩, "section 229"⟩,
  ⟨⟨"bnss", 277, "(1)"⟩, ⟨"bnss", 275, ""⟩, "section 275 or section 276"⟩,
  ⟨⟨"bnss", 277, "(1)"⟩, ⟨"bnss", 276, ""⟩, "section 275 or section 276"⟩,
  ⟨⟨"bnss", 278, "(1)"⟩, ⟨"bnss", 277, ""⟩, "section 277"⟩,
  ⟨⟨"bnss", 278, "(2)"⟩, ⟨"bnss", 364, ""⟩, "section 364 or section 401"⟩,
  ⟨⟨"bnss", 278, "(2)"⟩, ⟨"bnss", 401, ""⟩, "section 364 or section 401"⟩,
  ⟨⟨"bnss", 278, "(3)"⟩, ⟨"bnss", 275, ""⟩, "section 275 or section 278"⟩,
  ⟨⟨"bnss", 278, "(3)"⟩, ⟨"bnss", 278, ""⟩, "section 275 or section 278"⟩,
  ⟨⟨"bnss", 279, "(2)"⟩, ⟨"bnss", 279, "(1)"⟩, "sub-section (1)"⟩]

theorem chXXI_resolve : chXXI.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
