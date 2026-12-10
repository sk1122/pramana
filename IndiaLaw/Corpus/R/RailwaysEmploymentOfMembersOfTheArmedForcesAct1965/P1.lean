import IndiaLaw.Corpus.R.RailwaysEmploymentOfMembersOfTheArmedForcesAct1965

namespace IndiaLaw.Corpus.R.RailwaysEmploymentOfMembersOfTheArmedForcesAct1965
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"railways-employment-of-members-of-the-armed-forces-act-1965", "3", "(2)"⟩, ⟨"railways-employment-of-members-of-the-armed-forces-act-1965", "3", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.RailwaysEmploymentOfMembersOfTheArmedForcesAct1965
