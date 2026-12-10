import IndiaLaw.Corpus.R.ChandigarhDelegationOfPowersAct1987

namespace IndiaLaw.Corpus.R.ChandigarhDelegationOfPowersAct1987
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"chandigarh-delegation-of-powers-act-1987", "3", "(2)"⟩, ⟨"chandigarh-delegation-of-powers-act-1987", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"chandigarh-delegation-of-powers-act-1987", "3", "(3)"⟩, ⟨"chandigarh-delegation-of-powers-act-1987", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"chandigarh-delegation-of-powers-act-1987", "4", ""⟩, ⟨"chandigarh-delegation-of-powers-act-1987", "3", "(1)"⟩, "sub-section (1) of section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ChandigarhDelegationOfPowersAct1987
