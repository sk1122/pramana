import IndiaLaw.Corpus.R.ArmedForcesEmergencyDutiesAct1947

namespace IndiaLaw.Corpus.R.ArmedForcesEmergencyDutiesAct1947
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"armed-forces-emergency-duties-act-1947", "2", "(2)"⟩, ⟨"armed-forces-emergency-duties-act-1947", "2", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"armed-forces-emergency-duties-act-1947", "3", ""⟩, ⟨"armed-forces-emergency-duties-act-1947", "2", "(2)"⟩, "sub-section (2) of section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ArmedForcesEmergencyDutiesAct1947
