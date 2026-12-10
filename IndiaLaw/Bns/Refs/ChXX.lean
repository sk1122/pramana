import IndiaLaw.Index

namespace IndiaLaw.Bns.Refs
open IndiaLaw

/-- The references made in chapter XX (2). -/
def chXX : List Ref := [
  ⟨⟨"bns", 358, "(2)"⟩, ⟨"bns", 358, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bns", 358, "(4)"⟩, ⟨"bns", 358, "(2)"⟩, "sub-section (2)"⟩]

theorem chXX_resolve : chXX.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bns.Refs
