import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter X (7). -/
def chX : List Ref := [
  ⟨⟨"bnss", 144, "(1)(d)/proviso"⟩, ⟨"bnss", 144, "(1)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"bnss", 145, "(1)"⟩, ⟨"bnss", 144, ""⟩, "section 144"⟩,
  ⟨⟨"bnss", 145, "(3)"⟩, ⟨"bnss", 144, ""⟩, "section 144"⟩,
  ⟨⟨"bnss", 146, "(1)"⟩, ⟨"bnss", 144, ""⟩, "section 144"⟩,
  ⟨⟨"bnss", 146, "(2)"⟩, ⟨"bnss", 144, ""⟩, "section 144"⟩,
  ⟨⟨"bnss", 146, "(3)"⟩, ⟨"bnss", 144, ""⟩, "section 144"⟩,
  ⟨⟨"bnss", 146, "(4)"⟩, ⟨"bnss", 144, ""⟩, "section 144"⟩]

theorem chX_resolve : chX.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
