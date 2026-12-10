import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter XXIV (12). -/
def chXXIV : List Ref := [
  ⟨⟨"bnss", 302, "(2)"⟩, ⟨"bnss", 302, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 302, "(3)"⟩, ⟨"bnss", 302, "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bnss", 303, "(1)"⟩, ⟨"bnss", 303, "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bnss", 303, "(1)"⟩, ⟨"bnss", 302, ""⟩, "section 302"⟩,
  ⟨⟨"bnss", 303, "(2)"⟩, ⟨"bnss", 303, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 304, ""⟩, ⟨"bnss", 302, ""⟩, "section 302"⟩,
  ⟨⟨"bnss", 304, "(d)"⟩, ⟨"bnss", 303, ""⟩, "section 303"⟩,
  ⟨⟨"bnss", 304, "(d)/proviso"⟩, ⟨"bnss", 304, "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"bnss", 305, ""⟩, ⟨"bnss", 304, ""⟩, "section 304"⟩,
  ⟨⟨"bnss", 305, ""⟩, ⟨"bnss", 302, "(1)"⟩, "sub-section (1) of section 302"⟩,
  ⟨⟨"bnss", 305, ""⟩, ⟨"bnss", 302, "(2)"⟩, "sub-section (2) thereof"⟩,
  ⟨⟨"bnss", 306, ""⟩, ⟨"bnss", 319, ""⟩, "section 319"⟩]

theorem chXXIV_resolve : chXXIV.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
