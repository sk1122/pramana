import IndiaLaw.Constitution.Index

/-! bihar-and-west-bengal-transfer-of-territories-act-1956: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.BiharAndWestBengalTransferOfTerritoriesAct1956
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"bihar-and-west-bengal-transfer-of-territories-act-1956", "4", ""⟩, ⟨"coi-sch", "1", ""⟩, "the First Schedule"⟩,
  ⟨⟨"bihar-and-west-bengal-transfer-of-territories-act-1956", "5", ""⟩, ⟨"coi-sch", "4", ""⟩, "the Fourth Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.BiharAndWestBengalTransferOfTerritoriesAct1956
