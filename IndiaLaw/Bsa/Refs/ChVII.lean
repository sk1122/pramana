import IndiaLaw.Index

namespace IndiaLaw.Bsa.Refs
open IndiaLaw

/-- The references made in chapter VII (16). Resolved only by a looser reading:
    108/ill(c) -> bns 122(2): Act inferred from context
    108/ill(c) -> bns 122(2): Act inferred from context -/
def chVII : List Ref := [
  ⟨⟨"bsa", 108, "/ill(c)"⟩, ⟨"bns", 117, ""⟩, "Section 117 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bsa", 108, "/ill(c)"⟩, ⟨"bns", 122, "(2)"⟩, "sub-section (2) of section 122"⟩,
  ⟨⟨"bsa", 108, "/ill(c)"⟩, ⟨"bsa", 117, ""⟩, "section 117"⟩,
  ⟨⟨"bsa", 108, "/ill(c)"⟩, ⟨"bns", 122, "(2)"⟩, "sub-section (2) of section 122"⟩,
  ⟨⟨"bsa", 115, "(1)"⟩, ⟨"bsa", 115, "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bsa", 115, "(2)"⟩, ⟨"bsa", 115, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bsa", 115, "(2)(a)"⟩, ⟨"bns", 147, ""⟩, "section 147, section 148, section 149 or section 150 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bsa", 115, "(2)(a)"⟩, ⟨"bns", 148, ""⟩, "section 147, section 148, section 149 or section 150 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bsa", 115, "(2)(a)"⟩, ⟨"bns", 149, ""⟩, "section 147, section 148, section 149 or section 150 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bsa", 115, "(2)(a)"⟩, ⟨"bns", 150, ""⟩, "section 147, section 148, section 149 or section 150 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bsa", 115, "(2)(b)"⟩, ⟨"bns", 149, ""⟩, "section 149 or section 150 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bsa", 115, "(2)(b)"⟩, ⟨"bns", 150, ""⟩, "section 149 or section 150 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bsa", 117, "/expl1"⟩, ⟨"bns", 86, ""⟩, "section 86 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bsa", 118, "/expl1"⟩, ⟨"bns", 80, ""⟩, "section 80 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bsa", 120, ""⟩, ⟨"bns", 64, "(2)"⟩, "sub-section (2) of section 64 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bsa", 120, "/expl1"⟩, ⟨"bns", 63, ""⟩, "section 63 of the Bharatiya Nyaya Sanhita, 2023"⟩]

theorem chVII_resolve : chVII.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bsa.Refs
