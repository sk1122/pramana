import IndiaLaw.Index

namespace IndiaLaw.Bsa.Refs
open IndiaLaw

/-- The references made in chapter VI (1). -/
def chVI : List Ref := [
  ⟨⟨"bsa", 95, ""⟩, ⟨"bsa", 94, ""⟩, "section 94"⟩]

theorem chVI_resolve : chVI.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bsa.Refs
