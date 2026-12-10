import IndiaLaw.Index

namespace IndiaLaw.Bns.Refs
open IndiaLaw

/-- The references made in chapter III (12). -/
def chIII : List Ref := [
  ⟨⟨"bns", 29, ""⟩, ⟨"bns", 25, ""⟩, "sections 25, 26 and 27"⟩,
  ⟨⟨"bns", 29, ""⟩, ⟨"bns", 26, ""⟩, "sections 25, 26 and 27"⟩,
  ⟨⟨"bns", 29, ""⟩, ⟨"bns", 27, ""⟩, "sections 25, 26 and 27"⟩,
  ⟨⟨"bns", 30, "/expl1"⟩, ⟨"bns", 26, ""⟩, "sections 26, 27"⟩,
  ⟨⟨"bns", 30, "/expl1"⟩, ⟨"bns", 27, ""⟩, "sections 26, 27"⟩,
  ⟨⟨"bns", 35, ""⟩, ⟨"bns", 37, ""⟩, "section 37"⟩,
  ⟨⟨"bns", 38, ""⟩, ⟨"bns", 37, ""⟩, "section 37"⟩,
  ⟨⟨"bns", 39, ""⟩, ⟨"bns", 38, ""⟩, "section 38"⟩,
  ⟨⟨"bns", 39, ""⟩, ⟨"bns", 37, ""⟩, "section 37"⟩,
  ⟨⟨"bns", 41, ""⟩, ⟨"bns", 37, ""⟩, "section 37"⟩,
  ⟨⟨"bns", 42, ""⟩, ⟨"bns", 41, ""⟩, "section 41"⟩,
  ⟨⟨"bns", 42, ""⟩, ⟨"bns", 37, ""⟩, "section 37"⟩]

theorem chIII_resolve : chIII.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bns.Refs
