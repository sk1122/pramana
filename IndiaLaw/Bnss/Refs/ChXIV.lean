import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter XIV (15). -/
def chXIV : List Ref := [
  ⟨⟨"bnss", 202, "(2)"⟩, ⟨"bns", 82, ""⟩, "section 82 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 204, "(a)"⟩, ⟨"bnss", 242, ""⟩, "section 242, section 243 or section 244"⟩,
  ⟨⟨"bnss", 204, "(a)"⟩, ⟨"bnss", 243, ""⟩, "section 242, section 243 or section 244"⟩,
  ⟨⟨"bnss", 204, "(a)"⟩, ⟨"bnss", 244, ""⟩, "section 242, section 243 or section 244"⟩,
  ⟨⟨"bnss", 204, "(b)"⟩, ⟨"bnss", 246, ""⟩, "section 246"⟩,
  ⟨⟨"bnss", 207, "(1)"⟩, ⟨"bnss", 197, ""⟩, "sections 197 to 205"⟩,
  ⟨⟨"bnss", 207, "(1)"⟩, ⟨"bnss", 198, ""⟩, "sections 197 to 205"⟩,
  ⟨⟨"bnss", 207, "(1)"⟩, ⟨"bnss", 199, ""⟩, "sections 197 to 205"⟩,
  ⟨⟨"bnss", 207, "(1)"⟩, ⟨"bnss", 200, ""⟩, "sections 197 to 205"⟩,
  ⟨⟨"bnss", 207, "(1)"⟩, ⟨"bnss", 201, ""⟩, "sections 197 to 205"⟩,
  ⟨⟨"bnss", 207, "(1)"⟩, ⟨"bnss", 202, ""⟩, "sections 197 to 205"⟩,
  ⟨⟨"bnss", 207, "(1)"⟩, ⟨"bnss", 203, ""⟩, "sections 197 to 205"⟩,
  ⟨⟨"bnss", 207, "(1)"⟩, ⟨"bnss", 204, ""⟩, "sections 197 to 205"⟩,
  ⟨⟨"bnss", 207, "(1)"⟩, ⟨"bnss", 205, ""⟩, "sections 197 to 205"⟩,
  ⟨⟨"bnss", 209, ""⟩, ⟨"bnss", 208, ""⟩, "section 208"⟩]

theorem chXIV_resolve : chXIV.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
