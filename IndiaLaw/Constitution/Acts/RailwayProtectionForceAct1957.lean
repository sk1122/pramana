import IndiaLaw.Constitution.Index

/-! railway-protection-force-act-1957: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.RailwayProtectionForceAct1957
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"railway-protection-force-act-1957", "9", "(1)"⟩, ⟨"coi", "311", ""⟩, "article 311"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.RailwayProtectionForceAct1957
