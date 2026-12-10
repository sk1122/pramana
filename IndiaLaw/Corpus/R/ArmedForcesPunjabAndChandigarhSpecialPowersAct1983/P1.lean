import IndiaLaw.Corpus.R.ArmedForcesPunjabAndChandigarhSpecialPowersAct1983

namespace IndiaLaw.Corpus.R.ArmedForcesPunjabAndChandigarhSpecialPowersAct1983
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"armed-forces-punjab-and-chandigarh-special-powers-act-1983", "2", "(b)"⟩, ⟨"armed-forces-punjab-and-chandigarh-special-powers-act-1983", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ArmedForcesPunjabAndChandigarhSpecialPowersAct1983
