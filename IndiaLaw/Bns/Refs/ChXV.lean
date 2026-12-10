import IndiaLaw.Index

namespace IndiaLaw.Bns.Refs
open IndiaLaw

/-- The references made in chapter XV (2). -/
def chXV : List Ref := [
  ⟨⟨"bns", 294, "(1)"⟩, ⟨"bns", 294, "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bns", 295, ""⟩, ⟨"bns", 294, ""⟩, "section 294"⟩]

theorem chXV_resolve : chXV.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bns.Refs
