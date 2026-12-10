import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter XII (2). -/
def chXII : List Ref := [
  ⟨⟨"bnss", 170, "(2)"⟩, ⟨"bnss", 170, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 172, "(2)"⟩, ⟨"bnss", 172, "(1)"⟩, "sub-section (1)"⟩]

theorem chXII_resolve : chXII.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
