import IndiaLaw.Constitution.Index

/-! national-sports-university-act-2018: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.NationalSportsUniversityAct2018
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"national-sports-university-act-2018", "32", "(3)/proviso"⟩, ⟨"coi", "32", ""⟩, "articles 32 and 226"⟩,
  ⟨⟨"national-sports-university-act-2018", "32", "(3)/proviso"⟩, ⟨"coi", "226", ""⟩, "articles 32 and 226"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.NationalSportsUniversityAct2018
