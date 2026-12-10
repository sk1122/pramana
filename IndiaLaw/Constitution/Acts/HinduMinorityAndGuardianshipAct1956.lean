import IndiaLaw.Constitution.Index

/-! hindu-minority-and-guardianship-act-1956: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.HinduMinorityAndGuardianshipAct1956
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"hindu-minority-and-guardianship-act-1956", "3", "(2)"⟩, ⟨"coi", "366", "(25)"⟩, "clause (25) of article 366"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.HinduMinorityAndGuardianshipAct1956
