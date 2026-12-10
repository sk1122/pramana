import IndiaLaw.Constitution.Index

/-! central-universities-act-2009: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.CentralUniversitiesAct2009
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"central-universities-act-2009", "33", "(3)/proviso"⟩, ⟨"coi", "32", ""⟩, "articles 32 and 226"⟩,
  ⟨⟨"central-universities-act-2009", "33", "(3)/proviso"⟩, ⟨"coi", "226", ""⟩, "articles 32 and 226"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.CentralUniversitiesAct2009
