import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter XXXIX (6). -/
def chXXXIX : List Ref := [
  ⟨⟨"bnss", 520, ""⟩, ⟨"bnss", 447, ""⟩, "section 447"⟩,
  ⟨⟨"bnss", 524, ""⟩, ⟨"bnss", 127, ""⟩, "sections 127, 128, 129, 164 and 166"⟩,
  ⟨⟨"bnss", 524, ""⟩, ⟨"bnss", 128, ""⟩, "sections 127, 128, 129, 164 and 166"⟩,
  ⟨⟨"bnss", 524, ""⟩, ⟨"bnss", 129, ""⟩, "sections 127, 128, 129, 164 and 166"⟩,
  ⟨⟨"bnss", 524, ""⟩, ⟨"bnss", 164, ""⟩, "sections 127, 128, 129, 164 and 166"⟩,
  ⟨⟨"bnss", 524, ""⟩, ⟨"bnss", 166, ""⟩, "sections 127, 128, 129, 164 and 166"⟩]

theorem chXXXIX_resolve : chXXXIX.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
