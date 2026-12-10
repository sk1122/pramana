import IndiaLaw.Constitution.Index

/-! tripura-university-act-2006: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.TripuraUniversityAct2006
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"tripura-university-act-2006", "36", "(3)/proviso"⟩, ⟨"coi", "32", ""⟩, "articles 32 and 226"⟩,
  ⟨⟨"tripura-university-act-2006", "36", "(3)/proviso"⟩, ⟨"coi", "226", ""⟩, "articles 32 and 226"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.TripuraUniversityAct2006
