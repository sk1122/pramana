import IndiaLaw.Constitution.Index

/-! indira-gandhi-national-tribal-university-act-2007: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.IndiraGandhiNationalTribalUniversityAct2007
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"indira-gandhi-national-tribal-university-act-2007", "38", "(3)/proviso"⟩, ⟨"coi", "32", ""⟩, "articles 32 and 226"⟩,
  ⟨⟨"indira-gandhi-national-tribal-university-act-2007", "38", "(3)/proviso"⟩, ⟨"coi", "226", ""⟩, "articles 32 and 226"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.IndiraGandhiNationalTribalUniversityAct2007
