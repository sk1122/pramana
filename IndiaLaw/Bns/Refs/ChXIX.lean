import IndiaLaw.Index

namespace IndiaLaw.Bns.Refs
open IndiaLaw

/-- The references made in chapter XIX (2). -/
def chXIX : List Ref := [
  ⟨⟨"bns", 351, "(4)"⟩, ⟨"bns", 351, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bns", 353, "(3)"⟩, ⟨"bns", 353, "(2)"⟩, "sub-section (2)"⟩]

theorem chXIX_resolve : chXIX.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bns.Refs
