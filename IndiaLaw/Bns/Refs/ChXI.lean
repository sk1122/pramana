import IndiaLaw.Index

namespace IndiaLaw.Bns.Refs
open IndiaLaw

/-- The references made in chapter XI (6). -/
def chXI : List Ref := [
  ⟨⟨"bns", 189, "(5)/expl1"⟩, ⟨"bns", 189, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bns", 189, "(5)/expl1"⟩, ⟨"bns", 189, "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"bns", 189, "(8)"⟩, ⟨"bns", 189, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bns", 189, "(9)"⟩, ⟨"bns", 189, "(8)"⟩, "sub-section (8)"⟩,
  ⟨⟨"bns", 196, "(2)"⟩, ⟨"bns", 196, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bns", 197, "(2)"⟩, ⟨"bns", 197, "(1)"⟩, "sub-section (1)"⟩]

theorem chXI_resolve : chXI.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bns.Refs
