import IndiaLaw.Corpus.R.StateArmedPoliceForcesExtensionOfLawsAct1952

namespace IndiaLaw.Corpus.R.StateArmedPoliceForcesExtensionOfLawsAct1952
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"state-armed-police-forces-extension-of-laws-act-1952", "4", ""⟩, ⟨"state-armed-police-forces-extension-of-laws-act-1952", "2", ""⟩, "section 2 and 4"⟩,
  ⟨⟨"state-armed-police-forces-extension-of-laws-act-1952", "4", ""⟩, ⟨"state-armed-police-forces-extension-of-laws-act-1952", "4", ""⟩, "section 2 and 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.StateArmedPoliceForcesExtensionOfLawsAct1952
