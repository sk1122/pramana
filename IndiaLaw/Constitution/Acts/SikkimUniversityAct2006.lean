import IndiaLaw.Constitution.Index

/-! sikkim-university-act-2006: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.SikkimUniversityAct2006
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"sikkim-university-act-2006", "35", "(3)/proviso"⟩, ⟨"coi", "32", ""⟩, "articles 32 and 226"⟩,
  ⟨⟨"sikkim-university-act-2006", "35", "(3)/proviso"⟩, ⟨"coi", "226", ""⟩, "articles 32 and 226"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.SikkimUniversityAct2006
