import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter XXIII (25). -/
def chXXIII : List Ref := [
  ⟨⟨"bnss", 289, "(1)(a)"⟩, ⟨"bnss", 193, ""⟩, "section 193"⟩,
  ⟨⟨"bnss", 289, "(1)(b)"⟩, ⟨"bnss", 223, ""⟩, "section 223"⟩,
  ⟨⟨"bnss", 289, "(1)(b)"⟩, ⟨"bnss", 227, ""⟩, "section 227"⟩,
  ⟨⟨"bnss", 289, "(2)"⟩, ⟨"bnss", 289, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 290, "(2)"⟩, ⟨"bnss", 290, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 290, "(3)"⟩, ⟨"bnss", 290, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 290, "(4)"⟩, ⟨"bnss", 290, "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"bnss", 290, "(4)(b)"⟩, ⟨"bnss", 290, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 291, ""⟩, ⟨"bnss", 290, "(4)(a)"⟩, "clause (a) of sub-section (4) of section 290"⟩,
  ⟨⟨"bnss", 292, ""⟩, ⟨"bnss", 291, ""⟩, "section 291"⟩,
  ⟨⟨"bnss", 292, ""⟩, ⟨"bnss", 290, "(1)"⟩, "sub-section (1) of section 290"⟩,
  ⟨⟨"bnss", 293, ""⟩, ⟨"bnss", 292, ""⟩, "section 292"⟩,
  ⟨⟨"bnss", 293, "(a)"⟩, ⟨"bnss", 292, ""⟩, "section 292"⟩,
  ⟨⟨"bnss", 293, "(a)"⟩, ⟨"bnss", 401, ""⟩, "section 401"⟩,
  ⟨⟨"bnss", 293, "(b)"⟩, ⟨"bnss", 293, "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"bnss", 293, "(b)"⟩, ⟨"bnss", 401, ""⟩, "section 401"⟩,
  ⟨⟨"bnss", 293, "(c)"⟩, ⟨"bnss", 293, "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"bnss", 293, "(d)"⟩, ⟨"bnss", 293, "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"bnss", 293, "(d)"⟩, ⟨"bnss", 293, "(b)"⟩, "clause (b) or clause (c)"⟩,
  ⟨⟨"bnss", 293, "(d)"⟩, ⟨"bnss", 293, "(c)"⟩, "clause (b) or clause (c)"⟩,
  ⟨⟨"bnss", 294, ""⟩, ⟨"bnss", 293, ""⟩, "section 293"⟩,
  ⟨⟨"bnss", 297, ""⟩, ⟨"bnss", 468, ""⟩, "section 468"⟩,
  ⟨⟨"bnss", 298, "/expl1"⟩, ⟨"bnss", 2, "(1)(v)"⟩, "clause (v) of section 2"⟩,
  ⟨⟨"bnss", 298, "/expl1"⟩, ⟨"bnss", 19, ""⟩, "section 19"⟩,
  ⟨⟨"bnss", 299, ""⟩, ⟨"bnss", 290, ""⟩, "section 290"⟩]

theorem chXXIII_resolve : chXXIII.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
