import IndiaLaw.Corpus.R.ArmedForcesJammuAndKashmirSpecialPowersAct1990

namespace IndiaLaw.Corpus.R.ArmedForcesJammuAndKashmirSpecialPowersAct1990
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"armed-forces-jammu-and-kashmir-special-powers-act-1990", "2", "(b)"⟩, ⟨"armed-forces-jammu-and-kashmir-special-powers-act-1990", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ArmedForcesJammuAndKashmirSpecialPowersAct1990
