import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter XXXIII (31). -/
def chXXXIII : List Ref := [
  ⟨⟨"bnss", 447, "(1)(c)(i)"⟩, ⟨"bnss", 197, ""⟩, "sections 197 to 205"⟩,
  ⟨⟨"bnss", 447, "(1)(c)(i)"⟩, ⟨"bnss", 198, ""⟩, "sections 197 to 205"⟩,
  ⟨⟨"bnss", 447, "(1)(c)(i)"⟩, ⟨"bnss", 199, ""⟩, "sections 197 to 205"⟩,
  ⟨⟨"bnss", 447, "(1)(c)(i)"⟩, ⟨"bnss", 200, ""⟩, "sections 197 to 205"⟩,
  ⟨⟨"bnss", 447, "(1)(c)(i)"⟩, ⟨"bnss", 201, ""⟩, "sections 197 to 205"⟩,
  ⟨⟨"bnss", 447, "(1)(c)(i)"⟩, ⟨"bnss", 202, ""⟩, "sections 197 to 205"⟩,
  ⟨⟨"bnss", 447, "(1)(c)(i)"⟩, ⟨"bnss", 203, ""⟩, "sections 197 to 205"⟩,
  ⟨⟨"bnss", 447, "(1)(c)(i)"⟩, ⟨"bnss", 204, ""⟩, "sections 197 to 205"⟩,
  ⟨⟨"bnss", 447, "(1)(c)(i)"⟩, ⟨"bnss", 205, ""⟩, "sections 197 to 205"⟩,
  ⟨⟨"bnss", 447, "(3)"⟩, ⟨"bnss", 447, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 447, "(4)"⟩, ⟨"bnss", 447, "(7)"⟩, "sub-section (7)"⟩,
  ⟨⟨"bnss", 447, "(6)/proviso"⟩, ⟨"bnss", 346, ""⟩, "section 346"⟩,
  ⟨⟨"bnss", 447, "(7)"⟩, ⟨"bnss", 447, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 447, "(8)"⟩, ⟨"bnss", 447, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 447, "(9)"⟩, ⟨"bnss", 218, ""⟩, "section 218"⟩,
  ⟨⟨"bnss", 448, "(3)"⟩, ⟨"bnss", 447, "(3)"⟩, "sub-sections (3), (4), (5), (6), (7) and (9) of section 447"⟩,
  ⟨⟨"bnss", 448, "(3)"⟩, ⟨"bnss", 447, "(4)"⟩, "sub-sections (3), (4), (5), (6), (7) and (9) of section 447"⟩,
  ⟨⟨"bnss", 448, "(3)"⟩, ⟨"bnss", 447, "(5)"⟩, "sub-sections (3), (4), (5), (6), (7) and (9) of section 447"⟩,
  ⟨⟨"bnss", 448, "(3)"⟩, ⟨"bnss", 447, "(6)"⟩, "sub-sections (3), (4), (5), (6), (7) and (9) of section 447"⟩,
  ⟨⟨"bnss", 448, "(3)"⟩, ⟨"bnss", 447, "(7)"⟩, "sub-sections (3), (4), (5), (6), (7) and (9) of section 447"⟩,
  ⟨⟨"bnss", 448, "(3)"⟩, ⟨"bnss", 447, "(9)"⟩, "sub-sections (3), (4), (5), (6), (7) and (9) of section 447"⟩,
  ⟨⟨"bnss", 448, "(3)"⟩, ⟨"bnss", 448, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bnss", 448, "(3)"⟩, ⟨"bnss", 447, "(1)"⟩, "sub-section (1) of section 447"⟩,
  ⟨⟨"bnss", 448, "(3)"⟩, ⟨"bnss", 447, "(7)"⟩, "sub-section (7) of that section"⟩,
  ⟨⟨"bnss", 449, "(3)"⟩, ⟨"bnss", 449, "(1)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"bnss", 449, "(3)"⟩, ⟨"bnss", 449, "(2)"⟩, "sub-section (1) or sub-section (2)"⟩,
  ⟨⟨"bnss", 450, "(2)"⟩, ⟨"bnss", 212, "(2)"⟩, "sub-section (2) of section 212"⟩,
  ⟨⟨"bnss", 452, ""⟩, ⟨"bnss", 448, ""⟩, "section 448, section 449, section 450 or section 451"⟩,
  ⟨⟨"bnss", 452, ""⟩, ⟨"bnss", 449, ""⟩, "section 448, section 449, section 450 or section 451"⟩,
  ⟨⟨"bnss", 452, ""⟩, ⟨"bnss", 450, ""⟩, "section 448, section 449, section 450 or section 451"⟩,
  ⟨⟨"bnss", 452, ""⟩, ⟨"bnss", 451, ""⟩, "section 448, section 449, section 450 or section 451"⟩]

theorem chXXXIII_resolve : chXXXIII.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
