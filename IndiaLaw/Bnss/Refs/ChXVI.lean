import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter XVI (7). -/
def chXVI : List Ref := [
  ⟨⟨"bnss", 223, "(1)/proviso/proviso(b)"⟩, ⟨"bnss", 212, ""⟩, "section 212"⟩,
  ⟨⟨"bnss", 223, "(1)(b)/proviso"⟩, ⟨"bnss", 212, ""⟩, "section 212"⟩,
  ⟨⟨"bnss", 225, "(1)"⟩, ⟨"bnss", 212, ""⟩, "section 212"⟩,
  ⟨⟨"bnss", 225, "(1)/proviso(b)"⟩, ⟨"bnss", 223, ""⟩, "section 223"⟩,
  ⟨⟨"bnss", 225, "(2)"⟩, ⟨"bnss", 225, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 225, "(3)"⟩, ⟨"bnss", 225, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 226, ""⟩, ⟨"bnss", 225, ""⟩, "section 225"⟩]

theorem chXVI_resolve : chXVI.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
