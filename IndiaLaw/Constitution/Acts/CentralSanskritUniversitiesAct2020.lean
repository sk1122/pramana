import IndiaLaw.Constitution.Index

/-! central-sanskrit-universities-act-2020: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.CentralSanskritUniversitiesAct2020
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"central-sanskrit-universities-act-2020", "34", "(3)/proviso"⟩, ⟨"coi", "32", ""⟩, "articles 32 and 226"⟩,
  ⟨⟨"central-sanskrit-universities-act-2020", "34", "(3)/proviso"⟩, ⟨"coi", "226", ""⟩, "articles 32 and 226"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.CentralSanskritUniversitiesAct2020
