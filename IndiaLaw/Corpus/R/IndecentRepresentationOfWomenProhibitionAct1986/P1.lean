import IndiaLaw.Corpus.R.IndecentRepresentationOfWomenProhibitionAct1986

namespace IndiaLaw.Corpus.R.IndecentRepresentationOfWomenProhibitionAct1986
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"indecent-representation-of-women-prohibition-act-1986", "5", "(1)(c)"⟩, ⟨"indecent-representation-of-women-prohibition-act-1986", "5", "(1)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"indecent-representation-of-women-prohibition-act-1986", "5", "(3)"⟩, ⟨"indecent-representation-of-women-prohibition-act-1986", "5", "(1)(b)"⟩, "clause (b) or clause (c) of sub-section (1)"⟩,
  ⟨⟨"indecent-representation-of-women-prohibition-act-1986", "5", "(3)"⟩, ⟨"indecent-representation-of-women-prohibition-act-1986", "5", "(1)(c)"⟩, "clause (b) or clause (c) of sub-section (1)"⟩,
  ⟨⟨"indecent-representation-of-women-prohibition-act-1986", "6", ""⟩, ⟨"indecent-representation-of-women-prohibition-act-1986", "3", ""⟩, "section 3 or section 4"⟩,
  ⟨⟨"indecent-representation-of-women-prohibition-act-1986", "6", ""⟩, ⟨"indecent-representation-of-women-prohibition-act-1986", "4", ""⟩, "section 3 or section 4"⟩,
  ⟨⟨"indecent-representation-of-women-prohibition-act-1986", "7", "(2)"⟩, ⟨"indecent-representation-of-women-prohibition-act-1986", "7", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IndecentRepresentationOfWomenProhibitionAct1986
