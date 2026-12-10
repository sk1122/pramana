import IndiaLaw.Corpus.R.CentralArmedPoliceForcesGeneralAdministrationAct2026

namespace IndiaLaw.Corpus.R.CentralArmedPoliceForcesGeneralAdministrationAct2026
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"central-armed-police-forces-general-administration-act-2026", "4", "(2)"⟩, ⟨"central-armed-police-forces-general-administration-act-2026", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"central-armed-police-forces-general-administration-act-2026", "8", "(2)"⟩, ⟨"central-armed-police-forces-general-administration-act-2026", "2", ""⟩, "sections 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CentralArmedPoliceForcesGeneralAdministrationAct2026
