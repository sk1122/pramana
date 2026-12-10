import IndiaLaw.Constitution.Index

/-! kerala-state-legislature-delegation-of-powers-act-1959: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.KeralaStateLegislatureDelegationOfPowersAct1959
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"kerala-state-legislature-delegation-of-powers-act-1959", "2", ""⟩, ⟨"coi", "356", ""⟩, "article 356"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.KeralaStateLegislatureDelegationOfPowersAct1959
