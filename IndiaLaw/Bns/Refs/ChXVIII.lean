import IndiaLaw.Index

namespace IndiaLaw.Bns.Refs
open IndiaLaw

/-- The references made in chapter XVIII (8). -/
def chXVIII : List Ref := [
  ⟨⟨"bns", 339, ""⟩, ⟨"bns", 337, ""⟩, "section 337"⟩,
  ⟨⟨"bns", 339, ""⟩, ⟨"bns", 338, ""⟩, "section 338"⟩,
  ⟨⟨"bns", 341, "(1)"⟩, ⟨"bns", 338, ""⟩, "section 338"⟩,
  ⟨⟨"bns", 341, "(2)"⟩, ⟨"bns", 338, ""⟩, "section 338"⟩,
  ⟨⟨"bns", 342, "(1)"⟩, ⟨"bns", 338, ""⟩, "section 338"⟩,
  ⟨⟨"bns", 342, "(2)"⟩, ⟨"bns", 338, ""⟩, "section 338"⟩,
  ⟨⟨"bns", 350, "(2)"⟩, ⟨"bns", 350, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bns", 350, "(2)"⟩, ⟨"bns", 350, "(1)"⟩, "sub-section (1)"⟩]

theorem chXVIII_resolve : chXVIII.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bns.Refs
