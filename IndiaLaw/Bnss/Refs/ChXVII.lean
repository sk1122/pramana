import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter XVII (21). -/
def chXVII : List Ref := [
  ⟨⟨"bnss", 227, "(2)"⟩, ⟨"bnss", 227, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 227, "(3)"⟩, ⟨"bnss", 227, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 227, "(5)"⟩, ⟨"bnss", 90, ""⟩, "section 90"⟩,
  ⟨⟨"bnss", 229, "(1)"⟩, ⟨"bnss", 283, ""⟩, "section 283 or section 284"⟩,
  ⟨⟨"bnss", 229, "(1)"⟩, ⟨"bnss", 284, ""⟩, "section 283 or section 284"⟩,
  ⟨⟨"bnss", 229, "(3)"⟩, ⟨"bnss", 229, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 229, "(3)"⟩, ⟨"bnss", 359, ""⟩, "section 359"⟩,
  ⟨⟨"bnss", 230, "(ii)"⟩, ⟨"bnss", 173, ""⟩, "section 173"⟩,
  ⟨⟨"bnss", 230, "(iii)"⟩, ⟨"bnss", 180, "(3)"⟩, "sub-section (3) of section 180"⟩,
  ⟨⟨"bnss", 230, "(iii)"⟩, ⟨"bnss", 193, "(7)"⟩, "sub-section (7) of section 193"⟩,
  ⟨⟨"bnss", 230, "(iv)"⟩, ⟨"bnss", 183, ""⟩, "section 183"⟩,
  ⟨⟨"bnss", 230, "(v)"⟩, ⟨"bnss", 193, "(6)"⟩, "sub-section (6) of section 193"⟩,
  ⟨⟨"bnss", 230, "(v)/proviso"⟩, ⟨"bnss", 230, "(iii)"⟩, "clause (iii)"⟩,
  ⟨⟨"bnss", 231, ""⟩, ⟨"bnss", 227, ""⟩, "section 227"⟩,
  ⟨⟨"bnss", 231, "(i)"⟩, ⟨"bnss", 223, ""⟩, "section 223 or section 225"⟩,
  ⟨⟨"bnss", 231, "(i)"⟩, ⟨"bnss", 225, ""⟩, "section 223 or section 225"⟩,
  ⟨⟨"bnss", 231, "(ii)"⟩, ⟨"bnss", 180, ""⟩, "section 180 or section 183"⟩,
  ⟨⟨"bnss", 231, "(ii)"⟩, ⟨"bnss", 183, ""⟩, "section 180 or section 183"⟩,
  ⟨⟨"bnss", 232, "(a)"⟩, ⟨"bnss", 230, ""⟩, "section 230 or section 231"⟩,
  ⟨⟨"bnss", 232, "(a)"⟩, ⟨"bnss", 231, ""⟩, "section 230 or section 231"⟩,
  ⟨⟨"bnss", 233, "(2)"⟩, ⟨"bnss", 193, ""⟩, "section 193"⟩]

theorem chXVII_resolve : chXVII.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
