import IndiaLaw.Constitution.Index

/-! right-of-children-to-free-and-compulsory-education-act-2009: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.RightOfChildrenToFreeAndCompulsoryEducationAct2009
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"right-of-children-to-free-and-compulsory-education-act-2009", "1", "(4)"⟩, ⟨"coi", "29", ""⟩, "articles 29 and 30"⟩,
  ⟨⟨"right-of-children-to-free-and-compulsory-education-act-2009", "1", "(4)"⟩, ⟨"coi", "30", ""⟩, "articles 29 and 30"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.RightOfChildrenToFreeAndCompulsoryEducationAct2009
