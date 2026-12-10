import IndiaLaw.Corpus.R.PoliceForcesRestrictionOfRightsAct1966

namespace IndiaLaw.Corpus.R.PoliceForcesRestrictionOfRightsAct1966
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"police-forces-restriction-of-rights-act-1966", "4", ""⟩, ⟨"police-forces-restriction-of-rights-act-1966", "3", ""⟩, "section 3"⟩,
  ⟨⟨"police-forces-restriction-of-rights-act-1966", "5", "(2)"⟩, ⟨"police-forces-restriction-of-rights-act-1966", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"police-forces-restriction-of-rights-act-1966", "6", "(2)"⟩, ⟨"police-forces-restriction-of-rights-act-1966", "2", ""⟩, "sections 2 and 5"⟩,
  ⟨⟨"police-forces-restriction-of-rights-act-1966", "6", "(2)"⟩, ⟨"police-forces-restriction-of-rights-act-1966", "5", ""⟩, "sections 2 and 5"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PoliceForcesRestrictionOfRightsAct1966
