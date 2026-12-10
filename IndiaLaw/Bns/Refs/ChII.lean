import IndiaLaw.Index

namespace IndiaLaw.Bns.Refs
open IndiaLaw

/-- The references made in chapter II (1). -/
def chII : List Ref := [
  ⟨⟨"bns", 5, ""⟩, ⟨"bnss", 474, ""⟩, "section 474 of the Bharatiya Nagarik Suraksha Sanhita, 2023"⟩]

theorem chII_resolve : chII.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bns.Refs
