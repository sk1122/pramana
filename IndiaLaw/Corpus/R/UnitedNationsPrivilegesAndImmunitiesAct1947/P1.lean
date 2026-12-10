import IndiaLaw.Corpus.R.UnitedNationsPrivilegesAndImmunitiesAct1947

namespace IndiaLaw.Corpus.R.UnitedNationsPrivilegesAndImmunitiesAct1947
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"united-nations-privileges-and-immunities-act-1947", "4", "(2)"⟩, ⟨"united-nations-privileges-and-immunities-act-1947", "2", ""⟩, "sections 2 and 3"⟩,
  ⟨⟨"united-nations-privileges-and-immunities-act-1947", "4", "(2)"⟩, ⟨"united-nations-privileges-and-immunities-act-1947", "3", ""⟩, "sections 2 and 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.UnitedNationsPrivilegesAndImmunitiesAct1947
