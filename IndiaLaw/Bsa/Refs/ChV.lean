import IndiaLaw.Index

namespace IndiaLaw.Bsa.Refs
open IndiaLaw

/-- The references made in chapter V (30). -/
def chV : List Ref := [
  ⟨⟨"bsa", 60, "(a)(iii)"⟩, ⟨"bsa", 64, ""⟩, "section 64"⟩,
  ⟨⟨"bsa", 60, "(e)"⟩, ⟨"bsa", 74, ""⟩, "section 74"⟩,
  ⟨⟨"bsa", 60, "/expl1(i)"⟩, ⟨"bsa", 60, "(a)"⟩, "clauses (a), (c) and (d)"⟩,
  ⟨⟨"bsa", 60, "/expl1(i)"⟩, ⟨"bsa", 60, "(c)"⟩, "clauses (a), (c) and (d)"⟩,
  ⟨⟨"bsa", 60, "/expl1(i)"⟩, ⟨"bsa", 60, "(d)"⟩, "clauses (a), (c) and (d)"⟩,
  ⟨⟨"bsa", 60, "/expl1(ii)"⟩, ⟨"bsa", 60, "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"bsa", 60, "/expl1(iii)"⟩, ⟨"bsa", 60, "(e)"⟩, "clause (e) or (f)"⟩,
  ⟨⟨"bsa", 60, "/expl1(iii)"⟩, ⟨"bsa", 60, "(f)"⟩, "clause (e) or (f)"⟩,
  ⟨⟨"bsa", 60, "/expl1(iv)"⟩, ⟨"bsa", 60, "(g)"⟩, "clause (g)"⟩,
  ⟨⟨"bsa", 61, ""⟩, ⟨"bsa", 63, ""⟩, "section 63"⟩,
  ⟨⟨"bsa", 62, ""⟩, ⟨"bsa", 63, ""⟩, "section 63"⟩,
  ⟨⟨"bsa", 63, "(2)"⟩, ⟨"bsa", 63, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bsa", 63, "(3)"⟩, ⟨"bsa", 63, "(2)(a)"⟩, "clause (a) of sub-section (2)"⟩,
  ⟨⟨"bsa", 63, "(4)(b)"⟩, ⟨"bsa", 63, "(3)(a)"⟩, "clauses (a) to (e) of sub-section (3)"⟩,
  ⟨⟨"bsa", 63, "(4)(b)"⟩, ⟨"bsa", 63, "(3)(b)"⟩, "clauses (a) to (e) of sub-section (3)"⟩,
  ⟨⟨"bsa", 63, "(4)(b)"⟩, ⟨"bsa", 63, "(3)(c)"⟩, "clauses (a) to (e) of sub-section (3)"⟩,
  ⟨⟨"bsa", 63, "(4)(b)"⟩, ⟨"bsa", 63, "(3)(d)"⟩, "clauses (a) to (e) of sub-section (3)"⟩,
  ⟨⟨"bsa", 63, "(4)(b)"⟩, ⟨"bsa", 63, "(3)(e)"⟩, "clauses (a) to (e) of sub-section (3)"⟩,
  ⟨⟨"bsa", 63, "(4)(c)"⟩, ⟨"bsa", 63, "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bsa", 63, "(5)(b)"⟩, ⟨"bsa", 63, "(3)(a)"⟩, "clauses (a) to (e) of sub-section (3)"⟩,
  ⟨⟨"bsa", 63, "(5)(b)"⟩, ⟨"bsa", 63, "(3)(b)"⟩, "clauses (a) to (e) of sub-section (3)"⟩,
  ⟨⟨"bsa", 63, "(5)(b)"⟩, ⟨"bsa", 63, "(3)(c)"⟩, "clauses (a) to (e) of sub-section (3)"⟩,
  ⟨⟨"bsa", 63, "(5)(b)"⟩, ⟨"bsa", 63, "(3)(d)"⟩, "clauses (a) to (e) of sub-section (3)"⟩,
  ⟨⟨"bsa", 63, "(5)(b)"⟩, ⟨"bsa", 63, "(3)(e)"⟩, "clauses (a) to (e) of sub-section (3)"⟩,
  ⟨⟨"bsa", 64, ""⟩, ⟨"bsa", 60, "(a)"⟩, "clause (a) of section 60"⟩,
  ⟨⟨"bsa", 74, "(2)"⟩, ⟨"bsa", 74, "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bsa", 80, "/expl1"⟩, ⟨"bsa", 92, ""⟩, "section 92"⟩,
  ⟨⟨"bsa", 81, "/expl1"⟩, ⟨"bsa", 93, ""⟩, "section 93"⟩,
  ⟨⟨"bsa", 92, "/expl1"⟩, ⟨"bsa", 80, "/expl1"⟩, "Explanation to section 80"⟩,
  ⟨⟨"bsa", 93, "/expl1"⟩, ⟨"bsa", 81, "/expl1"⟩, "Explanation to section 81"⟩]

theorem chV_resolve : chV.all (Ref.resolves IndiaLaw.index) = true := by decide +kernel

end IndiaLaw.Bsa.Refs
