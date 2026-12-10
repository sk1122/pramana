import IndiaLaw.Constitution.Index

/-! english-and-foreign-languages-university-act-2006: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.EnglishAndForeignLanguagesUniversityAct2006
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"english-and-foreign-languages-university-act-2006", "35", "(3)/proviso"⟩, ⟨"coi", "32", ""⟩, "articles 32 and 226"⟩,
  ⟨⟨"english-and-foreign-languages-university-act-2006", "35", "(3)/proviso"⟩, ⟨"coi", "226", ""⟩, "articles 32 and 226"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.EnglishAndForeignLanguagesUniversityAct2006
