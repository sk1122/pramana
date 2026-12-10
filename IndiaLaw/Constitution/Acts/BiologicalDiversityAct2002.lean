import IndiaLaw.Constitution.Index

/-! biological-diversity-act-2002: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.BiologicalDiversityAct2002
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"biological-diversity-act-2002", "2", "(4)(g)(A)"⟩, ⟨"coi", "243Q", "(1)"⟩, "clause (1) of article 243Q"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.BiologicalDiversityAct2002
