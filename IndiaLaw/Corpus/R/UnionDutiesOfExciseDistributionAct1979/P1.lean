import IndiaLaw.Corpus.R.UnionDutiesOfExciseDistributionAct1979

namespace IndiaLaw.Corpus.R.UnionDutiesOfExciseDistributionAct1979
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"union-duties-of-excise-distribution-act-1979", "4", ""⟩, ⟨"union-duties-of-excise-distribution-act-1979", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.UnionDutiesOfExciseDistributionAct1979
