import IndiaLaw.Index

namespace IndiaLaw.Bsa.Refs
open IndiaLaw

/-- The references made in chapter III (1). -/
def chIII : List Ref := [
  ⟨⟨"bsa", 52, "(2)"⟩, ⟨"bsa", 52, "(1)"⟩, "sub-section (1)"⟩]

theorem chIII_resolve : chIII.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bsa.Refs
