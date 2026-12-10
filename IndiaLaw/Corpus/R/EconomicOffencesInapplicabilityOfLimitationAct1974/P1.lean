import IndiaLaw.Corpus.R.EconomicOffencesInapplicabilityOfLimitationAct1974

namespace IndiaLaw.Corpus.R.EconomicOffencesInapplicabilityOfLimitationAct1974
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"economic-offences-inapplicability-of-limitation-act-1974", "2", "(i)"⟩, ⟨"economic-offences-inapplicability-of-limitation-act-1974", "2", "(i)"⟩, "clause (i) or clause (ii)"⟩,
  ⟨⟨"economic-offences-inapplicability-of-limitation-act-1974", "2", "(i)"⟩, ⟨"economic-offences-inapplicability-of-limitation-act-1974", "2", ""⟩, "section 2"⟩,
  ⟨⟨"economic-offences-inapplicability-of-limitation-act-1974", "2", "(i)"⟩, ⟨"copyright-act-1957", "63", ""⟩, "section 63 of the Copyright Act, 1957"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.EconomicOffencesInapplicabilityOfLimitationAct1974
