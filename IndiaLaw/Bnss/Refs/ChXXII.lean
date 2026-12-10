import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter XXII (13). Resolved only by a looser reading:
    286(f) -> bnss 283(1)(b)(i): wrong level word
    286(f) -> bnss 283(1)(b)(ii): wrong level word
    286(f) -> bnss 283(1)(b)(iii): wrong level word -/
def chXXII : List Ref := [
  ⟨⟨"bnss", 283, "(1)(b)(i)"⟩, ⟨"bns", 303, "(2)"⟩, "sub-section (2) of section 303"⟩,
  ⟨⟨"bnss", 283, "(1)(b)(i)"⟩, ⟨"bns", 305, ""⟩, "section 305 or section 306 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 283, "(1)(b)(i)"⟩, ⟨"bns", 306, ""⟩, "section 305 or section 306 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 283, "(1)(b)(ii)"⟩, ⟨"bns", 317, "(2)"⟩, "sub-section (2) of section 317 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 283, "(1)(b)(iii)"⟩, ⟨"bns", 317, "(5)"⟩, "sub-section (5) of section 317 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 283, "(1)(b)(iv)"⟩, ⟨"bns", 331, "(2)"⟩, "sub-sections (2) and (3) of section 331 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 283, "(1)(b)(iv)"⟩, ⟨"bns", 331, "(3)"⟩, "sub-sections (2) and (3) of section 331 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 283, "(1)(b)(v)"⟩, ⟨"bnss", 352, ""⟩, "section 352"⟩,
  ⟨⟨"bnss", 283, "(1)(b)(v)"⟩, ⟨"bns", 351, "(2)"⟩, "sub-sections (2) and (3) of section 351 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 283, "(1)(b)(v)"⟩, ⟨"bns", 351, "(3)"⟩, "sub-sections (2) and (3) of section 351 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 286, "(f)"⟩, ⟨"bnss", 283, "(1)(b)(i)"⟩, "clause (i), clause (ii) or clause (iii) of sub-section (1) of section 283"⟩,
  ⟨⟨"bnss", 286, "(f)"⟩, ⟨"bnss", 283, "(1)(b)(ii)"⟩, "clause (i), clause (ii) or clause (iii) of sub-section (1) of section 283"⟩,
  ⟨⟨"bnss", 286, "(f)"⟩, ⟨"bnss", 283, "(1)(b)(iii)"⟩, "clause (i), clause (ii) or clause (iii) of sub-section (1) of section 283"⟩]

theorem chXXII_resolve : chXXII.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
