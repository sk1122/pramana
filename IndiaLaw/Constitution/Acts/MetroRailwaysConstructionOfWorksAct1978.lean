import IndiaLaw.Constitution.Index

/-! metro-railways-construction-of-works-act-1978: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.MetroRailwaysConstructionOfWorksAct1978
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"metro-railways-construction-of-works-act-1978", "2", "(1)(ha)"⟩, ⟨"coi", "243P", "(c)"⟩, "clause (c) of article 243P"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.MetroRailwaysConstructionOfWorksAct1978
