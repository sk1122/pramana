import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter XXXVIII (4). -/
def chXXXVIII : List Ref := [
  ⟨⟨"bnss", 513, ""⟩, ⟨"bnss", 514, ""⟩, "section 514"⟩,
  ⟨⟨"bnss", 514, "(1)"⟩, ⟨"bnss", 514, "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bnss", 514, "(3)/expl1"⟩, ⟨"bnss", 223, ""⟩, "section 223"⟩,
  ⟨⟨"bnss", 514, "(3)/expl1"⟩, ⟨"bnss", 173, ""⟩, "section 173"⟩]

theorem chXXXVIII_resolve : chXXXVIII.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
