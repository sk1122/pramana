import IndiaLaw.Constitution.Index

/-! acquired-territories-merger-act-1960: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.AcquiredTerritoriesMergerAct1960
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"acquired-territories-merger-act-1960", "2", "(h)"⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩,
  ⟨⟨"acquired-territories-merger-act-1960", "4", ""⟩, ⟨"coi-sch", "1", ""⟩, "the First Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.AcquiredTerritoriesMergerAct1960
