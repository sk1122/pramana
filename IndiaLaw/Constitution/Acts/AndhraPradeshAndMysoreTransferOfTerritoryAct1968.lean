import IndiaLaw.Constitution.Index

/-! andhra-pradesh-and-mysore-transfer-of-territory-act-1968: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.AndhraPradeshAndMysoreTransferOfTerritoryAct1968
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"andhra-pradesh-and-mysore-transfer-of-territory-act-1968", "4", ""⟩, ⟨"coi-sch", "1", ""⟩, "the First Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.AndhraPradeshAndMysoreTransferOfTerritoryAct1968
