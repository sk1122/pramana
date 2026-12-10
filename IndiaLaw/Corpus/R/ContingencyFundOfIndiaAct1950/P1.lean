import IndiaLaw.Corpus.R.ContingencyFundOfIndiaAct1950

namespace IndiaLaw.Corpus.R.ContingencyFundOfIndiaAct1950
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"contingency-fund-of-india-act-1950", "2", "(2)"⟩, ⟨"contingency-fund-of-india-act-1950", "2", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"contingency-fund-of-india-act-1950", "2", "(3)"⟩, ⟨"contingency-fund-of-india-act-1950", "2", "(2)"⟩, "sub-section (2)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ContingencyFundOfIndiaAct1950
