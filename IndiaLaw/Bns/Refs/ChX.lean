import IndiaLaw.Index

namespace IndiaLaw.Bns.Refs
open IndiaLaw

/-- The references made in chapter X (10). -/
def chX : List Ref := [
  ⟨⟨"bns", 182, "(2)"⟩, ⟨"bns", 182, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bns", 182, "(3)"⟩, ⟨"bns", 182, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bns", 186, "(4)"⟩, ⟨"bns", 178, ""⟩, "sections 178 to 181"⟩,
  ⟨⟨"bns", 186, "(4)"⟩, ⟨"bns", 179, ""⟩, "sections 178 to 181"⟩,
  ⟨⟨"bns", 186, "(4)"⟩, ⟨"bns", 180, ""⟩, "sections 178 to 181"⟩,
  ⟨⟨"bns", 186, "(4)"⟩, ⟨"bns", 181, ""⟩, "sections 178 to 181"⟩,
  ⟨⟨"bns", 186, "(4)"⟩, ⟨"bns", 183, ""⟩, "sections 183 to 185"⟩,
  ⟨⟨"bns", 186, "(4)"⟩, ⟨"bns", 184, ""⟩, "sections 183 to 185"⟩,
  ⟨⟨"bns", 186, "(4)"⟩, ⟨"bns", 185, ""⟩, "sections 183 to 185"⟩,
  ⟨⟨"bns", 186, "(4)"⟩, ⟨"bns", 2, "(12)"⟩, "clause (12) of section 2"⟩]

theorem chX_resolve : chX.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bns.Refs
