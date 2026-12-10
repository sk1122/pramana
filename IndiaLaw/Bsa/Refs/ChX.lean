import IndiaLaw.Index

namespace IndiaLaw.Bsa.Refs
open IndiaLaw

/-- The references made in chapter X (28). -/
def chX : List Ref := [
  ⟨⟨"bsa", 141, "(3)/ill(a)"⟩, ⟨"bsa", 26, ""⟩, "section 26"⟩,
  ⟨⟨"bsa", 149, "(c)/proviso"⟩, ⟨"bns", 64, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 69, section 70 or section 71 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bsa", 149, "(c)/proviso"⟩, ⟨"bns", 65, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 69, section 70 or section 71 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bsa", 149, "(c)/proviso"⟩, ⟨"bns", 66, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 69, section 70 or section 71 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bsa", 149, "(c)/proviso"⟩, ⟨"bns", 67, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 69, section 70 or section 71 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bsa", 149, "(c)/proviso"⟩, ⟨"bns", 68, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 69, section 70 or section 71 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bsa", 149, "(c)/proviso"⟩, ⟨"bns", 69, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 69, section 70 or section 71 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bsa", 149, "(c)/proviso"⟩, ⟨"bns", 70, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 69, section 70 or section 71 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bsa", 149, "(c)/proviso"⟩, ⟨"bns", 71, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 69, section 70 or section 71 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bsa", 150, ""⟩, ⟨"bsa", 137, ""⟩, "section 137"⟩,
  ⟨⟨"bsa", 152, ""⟩, ⟨"bsa", 151, ""⟩, "section 151"⟩,
  ⟨⟨"bsa", 157, "(2)"⟩, ⟨"bsa", 157, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bsa", 161, ""⟩, ⟨"bsa", 26, ""⟩, "section 26 or 27"⟩,
  ⟨⟨"bsa", 161, ""⟩, ⟨"bsa", 27, ""⟩, "section 26 or 27"⟩,
  ⟨⟨"bsa", 163, ""⟩, ⟨"bsa", 162, ""⟩, "section 162"⟩,
  ⟨⟨"bsa", 165, "(3)"⟩, ⟨"bns", 198, ""⟩, "section 198 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bsa", 168, "/proviso/proviso"⟩, ⟨"bsa", 127, ""⟩, "sections 127 to 136"⟩,
  ⟨⟨"bsa", 168, "/proviso/proviso"⟩, ⟨"bsa", 128, ""⟩, "sections 127 to 136"⟩,
  ⟨⟨"bsa", 168, "/proviso/proviso"⟩, ⟨"bsa", 129, ""⟩, "sections 127 to 136"⟩,
  ⟨⟨"bsa", 168, "/proviso/proviso"⟩, ⟨"bsa", 130, ""⟩, "sections 127 to 136"⟩,
  ⟨⟨"bsa", 168, "/proviso/proviso"⟩, ⟨"bsa", 131, ""⟩, "sections 127 to 136"⟩,
  ⟨⟨"bsa", 168, "/proviso/proviso"⟩, ⟨"bsa", 132, ""⟩, "sections 127 to 136"⟩,
  ⟨⟨"bsa", 168, "/proviso/proviso"⟩, ⟨"bsa", 133, ""⟩, "sections 127 to 136"⟩,
  ⟨⟨"bsa", 168, "/proviso/proviso"⟩, ⟨"bsa", 134, ""⟩, "sections 127 to 136"⟩,
  ⟨⟨"bsa", 168, "/proviso/proviso"⟩, ⟨"bsa", 135, ""⟩, "sections 127 to 136"⟩,
  ⟨⟨"bsa", 168, "/proviso/proviso"⟩, ⟨"bsa", 136, ""⟩, "sections 127 to 136"⟩,
  ⟨⟨"bsa", 168, "/proviso/proviso"⟩, ⟨"bsa", 151, ""⟩, "section 151 or 152"⟩,
  ⟨⟨"bsa", 168, "/proviso/proviso"⟩, ⟨"bsa", 152, ""⟩, "section 151 or 152"⟩]

theorem chX_resolve : chX.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bsa.Refs
