import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter XXV (27). -/
def chXXV : List Ref := [
  ⟨⟨"bnss", 309, "(1)"⟩, ⟨"bnss", 164, ""⟩, "sections 164 to 167"⟩,
  ⟨⟨"bnss", 309, "(1)"⟩, ⟨"bnss", 165, ""⟩, "sections 164 to 167"⟩,
  ⟨⟨"bnss", 309, "(1)"⟩, ⟨"bnss", 166, ""⟩, "sections 164 to 167"⟩,
  ⟨⟨"bnss", 309, "(1)"⟩, ⟨"bnss", 167, ""⟩, "sections 164 to 167"⟩,
  ⟨⟨"bnss", 309, "(1)"⟩, ⟨"bnss", 491, ""⟩, "section 491"⟩,
  ⟨⟨"bnss", 310, "(2)"⟩, ⟨"bnss", 310, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 312, ""⟩, ⟨"bnss", 310, ""⟩, "section 310 or section 311"⟩,
  ⟨⟨"bnss", 312, ""⟩, ⟨"bnss", 311, ""⟩, "section 310 or section 311"⟩,
  ⟨⟨"bnss", 312, "(c)"⟩, ⟨"bnss", 312, "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"bnss", 312, "(c)/proviso"⟩, ⟨"bnss", 312, "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"bnss", 313, "(1)"⟩, ⟨"bnss", 310, ""⟩, "section 310 or section 311"⟩,
  ⟨⟨"bnss", 313, "(1)"⟩, ⟨"bnss", 311, ""⟩, "section 310 or section 311"⟩,
  ⟨⟨"bnss", 323, "(1)"⟩, ⟨"bnss", 319, ""⟩, "section 319"⟩,
  ⟨⟨"bnss", 323, "(2)"⟩, ⟨"bsa", 27, ""⟩, "section 27 of the Bharatiya Sakshya Adhiniyam, 2023"⟩,
  ⟨⟨"bnss", 324, ""⟩, ⟨"bnss", 319, ""⟩, "section 319"⟩,
  ⟨⟨"bnss", 325, "(1)"⟩, ⟨"bnss", 321, ""⟩, "section 321"⟩,
  ⟨⟨"bnss", 325, "(1)"⟩, ⟨"bnss", 322, ""⟩, "section 322 and section 323"⟩,
  ⟨⟨"bnss", 325, "(1)"⟩, ⟨"bnss", 323, ""⟩, "section 322 and section 323"⟩,
  ⟨⟨"bnss", 325, "(1)"⟩, ⟨"bnss", 319, ""⟩, "section 319"⟩,
  ⟨⟨"bnss", 325, "(2)"⟩, ⟨"bnss", 325, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 327, "(1)/proviso"⟩, ⟨"bsa", 19, ""⟩, "section 19, section 26, section 27, section 158 or section 160 of the Bharatiya Sakshya Adhiniyam, 2023"⟩,
  ⟨⟨"bnss", 327, "(1)/proviso"⟩, ⟨"bsa", 26, ""⟩, "section 19, section 26, section 27, section 158 or section 160 of the Bharatiya Sakshya Adhiniyam, 2023"⟩,
  ⟨⟨"bnss", 327, "(1)/proviso"⟩, ⟨"bsa", 27, ""⟩, "section 19, section 26, section 27, section 158 or section 160 of the Bharatiya Sakshya Adhiniyam, 2023"⟩,
  ⟨⟨"bnss", 327, "(1)/proviso"⟩, ⟨"bsa", 158, ""⟩, "section 19, section 26, section 27, section 158 or section 160 of the Bharatiya Sakshya Adhiniyam, 2023"⟩,
  ⟨⟨"bnss", 327, "(1)/proviso"⟩, ⟨"bsa", 160, ""⟩, "section 19, section 26, section 27, section 158 or section 160 of the Bharatiya Sakshya Adhiniyam, 2023"⟩,
  ⟨⟨"bnss", 328, "(3)"⟩, ⟨"bsa", 129, ""⟩, "sections 129 and 130 of the Bharatiya Sakshya Adhiniyam, 2023"⟩,
  ⟨⟨"bnss", 328, "(3)"⟩, ⟨"bsa", 130, ""⟩, "sections 129 and 130 of the Bharatiya Sakshya Adhiniyam, 2023"⟩]

theorem chXXV_resolve : chXXV.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
