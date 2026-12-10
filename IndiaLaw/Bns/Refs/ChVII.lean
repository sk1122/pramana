import IndiaLaw.Index

namespace IndiaLaw.Bns.Refs
open IndiaLaw

/-- The references made in chapter VII (3). -/
def chVII : List Ref := [
  ⟨⟨"bns", 148, ""⟩, ⟨"bns", 147, ""⟩, "section 147"⟩,
  ⟨⟨"bns", 155, ""⟩, ⟨"bns", 153, ""⟩, "sections 153 and 154"⟩,
  ⟨⟨"bns", 155, ""⟩, ⟨"bns", 154, ""⟩, "sections 153 and 154"⟩]

theorem chVII_resolve : chVII.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bns.Refs
