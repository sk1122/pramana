import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter XXXVII (21). -/
def chXXXVII : List Ref := [
  ⟨⟨"bnss", 506, "(a)"⟩, ⟨"bnss", 97, ""⟩, "section 97"⟩,
  ⟨⟨"bnss", 506, "(b)"⟩, ⟨"bnss", 174, ""⟩, "section 174"⟩,
  ⟨⟨"bnss", 506, "(c)"⟩, ⟨"bnss", 196, ""⟩, "section 196"⟩,
  ⟨⟨"bnss", 506, "(d)"⟩, ⟨"bnss", 207, ""⟩, "section 207"⟩,
  ⟨⟨"bnss", 506, "(e)"⟩, ⟨"bnss", 210, "(1)(a)"⟩, "clause (a) or clause (b) of sub-section (1) of section 210"⟩,
  ⟨⟨"bnss", 506, "(e)"⟩, ⟨"bnss", 210, "(1)(b)"⟩, "clause (a) or clause (b) of sub-section (1) of section 210"⟩,
  ⟨⟨"bnss", 506, "(f)"⟩, ⟨"bnss", 212, "(2)"⟩, "sub-section (2) of section 212"⟩,
  ⟨⟨"bnss", 506, "(g)"⟩, ⟨"bnss", 343, ""⟩, "section 343"⟩,
  ⟨⟨"bnss", 506, "(h)"⟩, ⟨"bnss", 450, ""⟩, "section 450"⟩,
  ⟨⟨"bnss", 506, "(i)"⟩, ⟨"bnss", 504, ""⟩, "section 504 or section 505"⟩,
  ⟨⟨"bnss", 506, "(i)"⟩, ⟨"bnss", 505, ""⟩, "section 504 or section 505"⟩,
  ⟨⟨"bnss", 507, "(a)"⟩, ⟨"bnss", 85, ""⟩, "section 85"⟩,
  ⟨⟨"bnss", 507, "(h)"⟩, ⟨"bnss", 152, ""⟩, "section 152"⟩,
  ⟨⟨"bnss", 507, "(i)"⟩, ⟨"bnss", 162, ""⟩, "section 162"⟩,
  ⟨⟨"bnss", 507, "(k)"⟩, ⟨"bnss", 210, "(1)(c)"⟩, "clause (c) of sub-section (1) of section 210"⟩,
  ⟨⟨"bnss", 507, "(n)"⟩, ⟨"bnss", 364, ""⟩, "section 364"⟩,
  ⟨⟨"bnss", 507, "(p)"⟩, ⟨"bnss", 438, ""⟩, "section 438"⟩,
  ⟨⟨"bnss", 507, "(q)"⟩, ⟨"bnss", 491, ""⟩, "section 491"⟩,
  ⟨⟨"bnss", 509, "(1)"⟩, ⟨"bnss", 183, ""⟩, "section 183 or section 316"⟩,
  ⟨⟨"bnss", 509, "(1)"⟩, ⟨"bnss", 316, ""⟩, "section 183 or section 316"⟩,
  ⟨⟨"bnss", 509, "(1)"⟩, ⟨"bsa", 94, ""⟩, "section 94 of the Bharatiya Sakshya Adhiniyam, 2023"⟩]

theorem chXXXVII_resolve : chXXXVII.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
