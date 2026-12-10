import IndiaLaw.Constitution.Index

/-! new-delhi-municipal-council-act-1994: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.NewDelhiMunicipalCouncilAct1994
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"new-delhi-municipal-council-act-1994", "2", "(47)"⟩, ⟨"coi", "341", ""⟩, "article 341"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.NewDelhiMunicipalCouncilAct1994
