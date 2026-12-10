import IndiaLaw.Corpus.R.TyreCorporationOfIndiaLimitedDisinvestmentOfOwnershipAct2007

namespace IndiaLaw.Corpus.R.TyreCorporationOfIndiaLimitedDisinvestmentOfOwnershipAct2007
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"tyre-corporation-of-india-limited-disinvestment-of-ownership-act-2007", "4", ""⟩, ⟨"tyre-corporation-of-india-limited-disinvestment-of-ownership-act-2007", "2", ""⟩, "section 2"⟩,
  ⟨⟨"tyre-corporation-of-india-limited-disinvestment-of-ownership-act-2007", "5", "(2)"⟩, ⟨"tyre-corporation-of-india-limited-disinvestment-of-ownership-act-2007", "5", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.TyreCorporationOfIndiaLimitedDisinvestmentOfOwnershipAct2007
