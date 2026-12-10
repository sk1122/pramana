import IndiaLaw.Index

namespace IndiaLaw.Bns.Refs
open IndiaLaw

/-- The references made in chapter IX (2). -/
def chIX : List Ref := [
  ⟨⟨"bns", 171, "(2)"⟩, ⟨"bns", 171, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bns", 171, "(2)(b)"⟩, ⟨"bns", 171, "(1)"⟩, "sub-section (1)"⟩]

theorem chIX_resolve : chIX.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bns.Refs
