import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter I (3). -/
def chI : List Ref := [
  ⟨⟨"bnss", 2, "(1)(t)"⟩, ⟨"bnss", 193, "(3)"⟩, "sub-section (3) of section 193"⟩,
  ⟨⟨"bnss", 2, "(1)(v)"⟩, ⟨"bnss", 18, ""⟩, "section 18"⟩,
  ⟨⟨"bnss", 3, "(2)(b)"⟩, ⟨"bnss", 3, "(2)(a)"⟩, "clause (a)"⟩]

theorem chI_resolve : chI.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
