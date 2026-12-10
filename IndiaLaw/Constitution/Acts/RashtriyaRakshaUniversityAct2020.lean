import IndiaLaw.Constitution.Index

/-! rashtriya-raksha-university-act-2020: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.RashtriyaRakshaUniversityAct2020
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"rashtriya-raksha-university-act-2020", "40", "(3)/proviso"⟩, ⟨"coi", "32", ""⟩, "articles 32 and 226"⟩,
  ⟨⟨"rashtriya-raksha-university-act-2020", "40", "(3)/proviso"⟩, ⟨"coi", "226", ""⟩, "articles 32 and 226"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.RashtriyaRakshaUniversityAct2020
