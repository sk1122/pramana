import IndiaLaw.Index

namespace IndiaLaw.Bns.Refs
open IndiaLaw

/-- The references made in chapter XII (16). -/
def chXII : List Ref := [
  ⟨⟨"bns", 199, "(c)"⟩, ⟨"bnss", 173, "(1)"⟩, "sub-section (1) of section 173 of the Bharatiya Nagarik Suraksha Sanhita, 2023"⟩,
  ⟨⟨"bns", 199, "(c)"⟩, ⟨"bns", 64, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 70, section 71, section 74, section 76, section 77, section 79, section 124, section 143 or section 144"⟩,
  ⟨⟨"bns", 199, "(c)"⟩, ⟨"bns", 65, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 70, section 71, section 74, section 76, section 77, section 79, section 124, section 143 or section 144"⟩,
  ⟨⟨"bns", 199, "(c)"⟩, ⟨"bns", 66, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 70, section 71, section 74, section 76, section 77, section 79, section 124, section 143 or section 144"⟩,
  ⟨⟨"bns", 199, "(c)"⟩, ⟨"bns", 67, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 70, section 71, section 74, section 76, section 77, section 79, section 124, section 143 or section 144"⟩,
  ⟨⟨"bns", 199, "(c)"⟩, ⟨"bns", 68, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 70, section 71, section 74, section 76, section 77, section 79, section 124, section 143 or section 144"⟩,
  ⟨⟨"bns", 199, "(c)"⟩, ⟨"bns", 70, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 70, section 71, section 74, section 76, section 77, section 79, section 124, section 143 or section 144"⟩,
  ⟨⟨"bns", 199, "(c)"⟩, ⟨"bns", 71, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 70, section 71, section 74, section 76, section 77, section 79, section 124, section 143 or section 144"⟩,
  ⟨⟨"bns", 199, "(c)"⟩, ⟨"bns", 74, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 70, section 71, section 74, section 76, section 77, section 79, section 124, section 143 or section 144"⟩,
  ⟨⟨"bns", 199, "(c)"⟩, ⟨"bns", 76, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 70, section 71, section 74, section 76, section 77, section 79, section 124, section 143 or section 144"⟩,
  ⟨⟨"bns", 199, "(c)"⟩, ⟨"bns", 77, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 70, section 71, section 74, section 76, section 77, section 79, section 124, section 143 or section 144"⟩,
  ⟨⟨"bns", 199, "(c)"⟩, ⟨"bns", 79, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 70, section 71, section 74, section 76, section 77, section 79, section 124, section 143 or section 144"⟩,
  ⟨⟨"bns", 199, "(c)"⟩, ⟨"bns", 124, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 70, section 71, section 74, section 76, section 77, section 79, section 124, section 143 or section 144"⟩,
  ⟨⟨"bns", 199, "(c)"⟩, ⟨"bns", 143, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 70, section 71, section 74, section 76, section 77, section 79, section 124, section 143 or section 144"⟩,
  ⟨⟨"bns", 199, "(c)"⟩, ⟨"bns", 144, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 70, section 71, section 74, section 76, section 77, section 79, section 124, section 143 or section 144"⟩,
  ⟨⟨"bns", 200, ""⟩, ⟨"bnss", 397, ""⟩, "section 397 of the Bharatiya Nagarik Suraksha Sanhita, 2023"⟩]

theorem chXII_resolve : chXII.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bns.Refs
