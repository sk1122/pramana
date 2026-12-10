import IndiaLaw.Corpus.R.CentralBoardsOfRevenueAct1963

namespace IndiaLaw.Corpus.R.CentralBoardsOfRevenueAct1963
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"central-boards-of-revenue-act-1963", "2", "(a)"⟩, ⟨"central-boards-of-revenue-act-1963", "3", ""⟩, "section 3"⟩,
  ⟨⟨"central-boards-of-revenue-act-1963", "7", "(2)"⟩, ⟨"central-boards-of-revenue-act-1963", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"central-boards-of-revenue-act-1963", "8", "(2)"⟩, ⟨"central-boards-of-revenue-act-1963", "8", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CentralBoardsOfRevenueAct1963
