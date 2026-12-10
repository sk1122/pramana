import IndiaLaw.Index

namespace IndiaLaw.Bns.Refs
open IndiaLaw

/-- The references made in chapter V (36). -/
def chV : List Ref := [
  ⟨⟨"bns", 64, "(1)"⟩, ⟨"bns", 64, "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bns", 66, ""⟩, ⟨"bns", 64, "(1)"⟩, "sub-section (1) or sub-section (2) of section 64"⟩,
  ⟨⟨"bns", 66, ""⟩, ⟨"bns", 64, "(2)"⟩, "sub-section (1) or sub-section (2) of section 64"⟩,
  ⟨⟨"bns", 67, "/expl1"⟩, ⟨"bns", 63, "(a)"⟩, "clauses (a) to (d) of section 63"⟩,
  ⟨⟨"bns", 67, "/expl1"⟩, ⟨"bns", 63, "(b)"⟩, "clauses (a) to (d) of section 63"⟩,
  ⟨⟨"bns", 67, "/expl1"⟩, ⟨"bns", 63, "(c)"⟩, "clauses (a) to (d) of section 63"⟩,
  ⟨⟨"bns", 67, "/expl1"⟩, ⟨"bns", 63, "(d)"⟩, "clauses (a) to (d) of section 63"⟩,
  ⟨⟨"bns", 68, "/expl1"⟩, ⟨"bns", 63, "(a)"⟩, "clauses (a) to (d) of section 63"⟩,
  ⟨⟨"bns", 68, "/expl1"⟩, ⟨"bns", 63, "(b)"⟩, "clauses (a) to (d) of section 63"⟩,
  ⟨⟨"bns", 68, "/expl1"⟩, ⟨"bns", 63, "(c)"⟩, "clauses (a) to (d) of section 63"⟩,
  ⟨⟨"bns", 68, "/expl1"⟩, ⟨"bns", 63, "(d)"⟩, "clauses (a) to (d) of section 63"⟩,
  ⟨⟨"bns", 68, "/expl2"⟩, ⟨"bns", 63, "/expl1"⟩, "Explanation 1 to section 63"⟩,
  ⟨⟨"bns", 68, "/expl4"⟩, ⟨"bns", 64, "(2)/expl1"⟩, "clauses (b) and (d) of the Explanation to sub-section (2) of section 64"⟩,
  ⟨⟨"bns", 71, ""⟩, ⟨"bns", 64, ""⟩, "section 64 or section 65 or section 66 or section 70"⟩,
  ⟨⟨"bns", 71, ""⟩, ⟨"bns", 65, ""⟩, "section 64 or section 65 or section 66 or section 70"⟩,
  ⟨⟨"bns", 71, ""⟩, ⟨"bns", 66, ""⟩, "section 64 or section 65 or section 66 or section 70"⟩,
  ⟨⟨"bns", 71, ""⟩, ⟨"bns", 70, ""⟩, "section 64 or section 65 or section 66 or section 70"⟩,
  ⟨⟨"bns", 72, "(1)"⟩, ⟨"bns", 64, ""⟩, "section 64 or section 65 or section 66 or section 67 or section 68 or section 69 or section 70 or section 71"⟩,
  ⟨⟨"bns", 72, "(1)"⟩, ⟨"bns", 65, ""⟩, "section 64 or section 65 or section 66 or section 67 or section 68 or section 69 or section 70 or section 71"⟩,
  ⟨⟨"bns", 72, "(1)"⟩, ⟨"bns", 66, ""⟩, "section 64 or section 65 or section 66 or section 67 or section 68 or section 69 or section 70 or section 71"⟩,
  ⟨⟨"bns", 72, "(1)"⟩, ⟨"bns", 67, ""⟩, "section 64 or section 65 or section 66 or section 67 or section 68 or section 69 or section 70 or section 71"⟩,
  ⟨⟨"bns", 72, "(1)"⟩, ⟨"bns", 68, ""⟩, "section 64 or section 65 or section 66 or section 67 or section 68 or section 69 or section 70 or section 71"⟩,
  ⟨⟨"bns", 72, "(1)"⟩, ⟨"bns", 69, ""⟩, "section 64 or section 65 or section 66 or section 67 or section 68 or section 69 or section 70 or section 71"⟩,
  ⟨⟨"bns", 72, "(1)"⟩, ⟨"bns", 70, ""⟩, "section 64 or section 65 or section 66 or section 67 or section 68 or section 69 or section 70 or section 71"⟩,
  ⟨⟨"bns", 72, "(1)"⟩, ⟨"bns", 71, ""⟩, "section 64 or section 65 or section 66 or section 67 or section 68 or section 69 or section 70 or section 71"⟩,
  ⟨⟨"bns", 72, "(2)"⟩, ⟨"bns", 72, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bns", 73, ""⟩, ⟨"bns", 72, ""⟩, "section 72"⟩,
  ⟨⟨"bns", 75, "(2)"⟩, ⟨"bns", 75, "(1)(i)"⟩, "clause (i) or clause (ii) or clause (iii) of sub-section (1)"⟩,
  ⟨⟨"bns", 75, "(2)"⟩, ⟨"bns", 75, "(1)(ii)"⟩, "clause (i) or clause (ii) or clause (iii) of sub-section (1)"⟩,
  ⟨⟨"bns", 75, "(2)"⟩, ⟨"bns", 75, "(1)(iii)"⟩, "clause (i) or clause (ii) or clause (iii) of sub-section (1)"⟩,
  ⟨⟨"bns", 75, "(3)"⟩, ⟨"bns", 75, "(1)(iv)"⟩, "clause (iv) of sub-section (1)"⟩,
  ⟨⟨"bns", 82, "(2)"⟩, ⟨"bns", 82, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bns", 86, ""⟩, ⟨"bns", 85, ""⟩, "section 85"⟩,
  ⟨⟨"bns", 89, ""⟩, ⟨"bns", 88, ""⟩, "section 88"⟩,
  ⟨⟨"bns", 90, "(2)"⟩, ⟨"bns", 90, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bns", 99, "/expl2"⟩, ⟨"bns", 98, ""⟩, "section 98"⟩]

theorem chV_resolve : chV.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bns.Refs
