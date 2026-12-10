import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter XXX (2). -/
def chXXX : List Ref := [
  ⟨⟨"bnss", 409, ""⟩, ⟨"bnss", 407, ""⟩, "section 407"⟩,
  ⟨⟨"bnss", 411, ""⟩, ⟨"bnss", 433, ""⟩, "section 433"⟩]

theorem chXXX_resolve : chXXX.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
