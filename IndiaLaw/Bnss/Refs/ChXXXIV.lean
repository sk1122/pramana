import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter XXXIV (29). -/
def chXXXIV : List Ref := [
  ⟨⟨"bnss", 457, "(3)"⟩, ⟨"bnss", 457, "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bnss", 458, "(1)"⟩, ⟨"bnss", 453, ""⟩, "section 453"⟩,
  ⟨⟨"bnss", 458, "(2)"⟩, ⟨"bnss", 458, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 461, "(1)(b)/proviso"⟩, ⟨"bnss", 395, ""⟩, "section 395"⟩,
  ⟨⟨"bnss", 461, "(2)"⟩, ⟨"bnss", 461, "(1)(a)"⟩, "clause (a) of sub-section (1)"⟩,
  ⟨⟨"bnss", 461, "(3)"⟩, ⟨"bnss", 461, "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"bnss", 462, ""⟩, ⟨"bnss", 461, "(1)(a)"⟩, "clause (a) of sub-section (1) of section 461"⟩,
  ⟨⟨"bnss", 463, ""⟩, ⟨"bnss", 461, "(1)(b)"⟩, "clause (b) of sub-section (1) of section 461"⟩,
  ⟨⟨"bnss", 463, ""⟩, ⟨"bnss", 461, "(3)"⟩, "sub-section (3) of the said section"⟩,
  ⟨⟨"bnss", 464, "(2)"⟩, ⟨"bnss", 464, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 466, "(3)"⟩, ⟨"bnss", 466, "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bnss", 467, "(1)/proviso"⟩, ⟨"bnss", 141, ""⟩, "section 141"⟩,
  ⟨⟨"bnss", 468, "/proviso"⟩, ⟨"bnss", 475, ""⟩, "section 475"⟩,
  ⟨⟨"bnss", 469, "(1)"⟩, ⟨"bnss", 466, ""⟩, "section 466 or section 467"⟩,
  ⟨⟨"bnss", 469, "(1)"⟩, ⟨"bnss", 467, ""⟩, "section 466 or section 467"⟩,
  ⟨⟨"bnss", 471, "/proviso"⟩, ⟨"bnss", 461, ""⟩, "section 461"⟩,
  ⟨⟨"bnss", 471, "/proviso"⟩, ⟨"bnss", 400, ""⟩, "section 400"⟩,
  ⟨⟨"bnss", 471, "/proviso"⟩, ⟨"bnss", 461, "(1)"⟩, "sub-section (1) of section 461"⟩,
  ⟨⟨"bnss", 471, "/proviso"⟩, ⟨"bnss", 395, ""⟩, "section 395"⟩,
  ⟨⟨"bnss", 471, "/proviso"⟩, ⟨"bnss", 400, ""⟩, "section 400"⟩,
  ⟨⟨"bnss", 472, "(2)"⟩, ⟨"bnss", 472, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 473, "(7)"⟩, ⟨"bnss", 474, ""⟩, "section 474"⟩,
  ⟨⟨"bnss", 473, "(7)(a)"⟩, ⟨"bnss", 473, "(6)"⟩, "sub-section (6)"⟩,
  ⟨⟨"bnss", 475, ""⟩, ⟨"bnss", 473, ""⟩, "section 473"⟩,
  ⟨⟨"bnss", 475, ""⟩, ⟨"bnss", 474, ""⟩, "section 474"⟩,
  ⟨⟨"bnss", 476, ""⟩, ⟨"bnss", 473, ""⟩, "sections 473 and 474"⟩,
  ⟨⟨"bnss", 476, ""⟩, ⟨"bnss", 474, ""⟩, "sections 473 and 474"⟩,
  ⟨⟨"bnss", 477, "(1)"⟩, ⟨"bnss", 473, ""⟩, "sections 473 and 474"⟩,
  ⟨⟨"bnss", 477, "(1)"⟩, ⟨"bnss", 474, ""⟩, "sections 473 and 474"⟩]

theorem chXXXIV_resolve : chXXXIV.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
