import IndiaLaw.Constitution.Index

/-! naga-hills-tuensang-area-act-1957: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.NagaHillsTuensangAreaAct1957
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"naga-hills-tuensang-area-act-1957", "3", ""⟩, ⟨"coi-sch", "6", ""⟩, "the Sixth Schedule"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.NagaHillsTuensangAreaAct1957
