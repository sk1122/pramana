import IndiaLaw.Index

namespace IndiaLaw.Bsa.Refs
open IndiaLaw

/-- The references made in chapter IX (2). -/
def chIX : List Ref := [
  ⟨⟨"bsa", 132, "(2)"⟩, ⟨"bsa", 132, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bsa", 133, ""⟩, ⟨"bsa", 132, ""⟩, "section 132"⟩]

theorem chIX_resolve : chIX.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bsa.Refs
