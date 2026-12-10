import IndiaLaw.Constitution.Index

/-! armed-forces-jammu-and-kashmir-special-powers-act-1990: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.ArmedForcesJammuAndKashmirSpecialPowersAct1990
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"armed-forces-jammu-and-kashmir-special-powers-act-1990", "3", "/expl1"⟩, ⟨"coi", "248", ""⟩, "article 248"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.ArmedForcesJammuAndKashmirSpecialPowersAct1990
