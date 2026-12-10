import IndiaLaw.Index

namespace IndiaLaw.Bns.Refs
open IndiaLaw

/-- The references made in chapter VI (12). -/
def chVI : List Ref := [
  ⟨⟨"bns", 109, "(2)"⟩, ⟨"bns", 109, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bns", 109, "(2)/ill(c)"⟩, ⟨"bns", 109, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bns", 115, "(2)"⟩, ⟨"bns", 122, "(1)"⟩, "sub-section (1) of section 122"⟩,
  ⟨⟨"bns", 117, "(2)"⟩, ⟨"bns", 122, "(2)"⟩, "sub-section (2) of section 122"⟩,
  ⟨⟨"bns", 117, "(3)"⟩, ⟨"bns", 117, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bns", 118, "(1)"⟩, ⟨"bns", 122, "(1)"⟩, "sub-section (1) of section 122"⟩,
  ⟨⟨"bns", 118, "(2)"⟩, ⟨"bns", 122, "(2)"⟩, "sub-section (2) of section 122"⟩,
  ⟨⟨"bns", 118, "(2)"⟩, ⟨"bns", 1, ""⟩, "section (1)"⟩,
  ⟨⟨"bns", 119, "(2)"⟩, ⟨"bns", 119, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bns", 120, "(2)"⟩, ⟨"bns", 120, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bns", 122, "(2)/expl1"⟩, ⟨"bns", 101, "/exc1"⟩, "Exception 1 of section 101"⟩,
  ⟨⟨"bns", 136, "/expl1"⟩, ⟨"bns", 131, ""⟩, "section 131"⟩]

theorem chVI_resolve : chVI.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bns.Refs
