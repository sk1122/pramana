import IndiaLaw.Index

namespace IndiaLaw.Bns.Refs
open IndiaLaw

/-- The references made in chapter IV (1). -/
def chIV : List Ref := [
  ⟨⟨"bns", 52, ""⟩, ⟨"bns", 51, ""⟩, "section 51"⟩]

theorem chIV_resolve : chIV.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bns.Refs
