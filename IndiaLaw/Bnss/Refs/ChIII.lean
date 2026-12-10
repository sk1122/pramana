import IndiaLaw.Index

namespace IndiaLaw.Bnss.Refs
open IndiaLaw

/-- The references made in chapter III (11). -/
def chIII : List Ref := [
  ⟨⟨"bnss", 21, "(a)(iii)/proviso"⟩, ⟨"bns", 64, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 69, section 70 or section 71 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 21, "(a)(iii)/proviso"⟩, ⟨"bns", 65, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 69, section 70 or section 71 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 21, "(a)(iii)/proviso"⟩, ⟨"bns", 66, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 69, section 70 or section 71 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 21, "(a)(iii)/proviso"⟩, ⟨"bns", 67, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 69, section 70 or section 71 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 21, "(a)(iii)/proviso"⟩, ⟨"bns", 68, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 69, section 70 or section 71 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 21, "(a)(iii)/proviso"⟩, ⟨"bns", 69, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 69, section 70 or section 71 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 21, "(a)(iii)/proviso"⟩, ⟨"bns", 70, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 69, section 70 or section 71 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 21, "(a)(iii)/proviso"⟩, ⟨"bns", 71, ""⟩, "section 64, section 65, section 66, section 67, section 68, section 69, section 70 or section 71 of the Bharatiya Nyaya Sanhita, 2023"⟩,
  ⟨⟨"bnss", 24, "(1)/proviso(a)"⟩, ⟨"bnss", 23, ""⟩, "section 23"⟩,
  ⟨⟨"bnss", 24, "(2)"⟩, ⟨"bnss", 23, ""⟩, "section 23"⟩,
  ⟨⟨"bnss", 25, "(1)"⟩, ⟨"bns", 9, ""⟩, "section 9 of the Bharatiya Nyaya Sanhita, 2023"⟩]

theorem chIII_resolve : chIII.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bnss.Refs
