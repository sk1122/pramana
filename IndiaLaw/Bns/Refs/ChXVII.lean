import IndiaLaw.Index

namespace IndiaLaw.Bns.Refs
open IndiaLaw

/-- The references made in chapter XVII (2). -/
def chXVII : List Ref := [
  ⟨⟨"bns", 316, "(1)/expl1"⟩, ⟨"bns", 17, ""⟩, "section 17"⟩,
  ⟨⟨"bns", 327, "(2)"⟩, ⟨"bns", 327, "(1)"⟩, "sub-section (1)"⟩]

theorem chXVII_resolve : chXVII.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bns.Refs
