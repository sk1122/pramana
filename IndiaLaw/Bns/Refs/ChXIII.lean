import IndiaLaw.Index

namespace IndiaLaw.Bns.Refs
open IndiaLaw

/-- The references made in chapter XIII (24). -/
def chXIII : List Ref := [
  ⟨⟨"bns", 209, ""⟩, ⟨"bnss", 84, "(1)"⟩, "sub-section (1) of section 84 of the Bharatiya Nagarik Suraksha Sanhita, 2023"⟩,
  ⟨⟨"bns", 209, ""⟩, ⟨"bnss", 84, "(4)"⟩, "sub-section (4) of that section"⟩,
  ⟨⟨"bns", 211, "(c)"⟩, ⟨"bnss", 394, ""⟩, "section 394 of the Bharatiya Nagarik Suraksha Sanhita, 2023"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 211, ""⟩, "section 211"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 103, ""⟩, "sections, namely, 103, 105, 307"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 105, ""⟩, "sections, namely, 103, 105, 307"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 307, ""⟩, "sections, namely, 103, 105, 307"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 309, "(2)"⟩, "sub-sections (2), (3) and (4) of section 309"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 309, "(3)"⟩, "sub-sections (2), (3) and (4) of section 309"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 309, "(4)"⟩, "sub-sections (2), (3) and (4) of section 309"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 310, "(2)"⟩, "sub-sections (2), (3), (4) and (5) of section 310, 311, 312"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 310, "(3)"⟩, "sub-sections (2), (3), (4) and (5) of section 310, 311, 312"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 310, "(4)"⟩, "sub-sections (2), (3), (4) and (5) of section 310, 311, 312"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 310, "(5)"⟩, "sub-sections (2), (3), (4) and (5) of section 310, 311, 312"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 311, ""⟩, "sub-sections (2), (3), (4) and (5) of section 310, 311, 312"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 312, ""⟩, "sub-sections (2), (3), (4) and (5) of section 310, 311, 312"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 326, "(f)"⟩, "clauses (f) and (g) of section 326"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 326, "(g)"⟩, "clauses (f) and (g) of section 326"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 331, "(4)"⟩, "sub-sections (4), (6), (7) and (8) of section 331"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 331, "(6)"⟩, "sub-sections (4), (6), (7) and (8) of section 331"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 331, "(7)"⟩, "sub-sections (4), (6), (7) and (8) of section 331"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 331, "(8)"⟩, "sub-sections (4), (6), (7) and (8) of section 331"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 332, "(a)"⟩, "clauses (a) and (b) of section 332"⟩,
  ⟨⟨"bns", 212, "/expl1"⟩, ⟨"bns", 332, "(b)"⟩, "clauses (a) and (b) of section 332"⟩]

theorem chXIII_resolve : chXIII.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bns.Refs
