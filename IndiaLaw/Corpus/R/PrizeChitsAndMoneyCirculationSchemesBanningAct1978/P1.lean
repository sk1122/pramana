import IndiaLaw.Corpus.R.PrizeChitsAndMoneyCirculationSchemesBanningAct1978

namespace IndiaLaw.Corpus.R.PrizeChitsAndMoneyCirculationSchemesBanningAct1978
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"prize-chits-and-money-circulation-schemes-banning-act-1978", "4", ""⟩, ⟨"prize-chits-and-money-circulation-schemes-banning-act-1978", "3", ""⟩, "section 3"⟩,
  ⟨⟨"prize-chits-and-money-circulation-schemes-banning-act-1978", "6", "(2)"⟩, ⟨"prize-chits-and-money-circulation-schemes-banning-act-1978", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"prize-chits-and-money-circulation-schemes-banning-act-1978", "11", "(a)"⟩, ⟨"banking-regulation-act-1949", "5", "(c)"⟩, "clause (c) of section 5 of the Banking Regulation Act, 1949"⟩,
  ⟨⟨"prize-chits-and-money-circulation-schemes-banning-act-1978", "11", "(a)"⟩, ⟨"banking-regulation-act-1949", "51", ""⟩, "section 51 of that Act"⟩,
  ⟨⟨"prize-chits-and-money-circulation-schemes-banning-act-1978", "11", "(a)"⟩, ⟨"state-bank-of-india-act-1955", "3", ""⟩, "section 3 of the State Bank of India Act, 1955"⟩,
  ⟨⟨"prize-chits-and-money-circulation-schemes-banning-act-1978", "11", "(a)"⟩, ⟨"regional-rural-banks-act-1976", "3", ""⟩, "section 3 of the Regional Rural Banks Act, 1976"⟩,
  ⟨⟨"prize-chits-and-money-circulation-schemes-banning-act-1978", "12", "(2)"⟩, ⟨"prize-chits-and-money-circulation-schemes-banning-act-1978", "12", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"prize-chits-and-money-circulation-schemes-banning-act-1978", "12", "(4)"⟩, ⟨"prize-chits-and-money-circulation-schemes-banning-act-1978", "12", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"prize-chits-and-money-circulation-schemes-banning-act-1978", "12", "(5)"⟩, ⟨"prize-chits-and-money-circulation-schemes-banning-act-1978", "12", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"prize-chits-and-money-circulation-schemes-banning-act-1978", "13", "(2)(a)"⟩, ⟨"prize-chits-and-money-circulation-schemes-banning-act-1978", "12", "(1)"⟩, "sub-section (1) of section 12"⟩,
  ⟨⟨"prize-chits-and-money-circulation-schemes-banning-act-1978", "14", "(2)"⟩, ⟨"prize-chits-and-money-circulation-schemes-banning-act-1978", "14", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PrizeChitsAndMoneyCirculationSchemesBanningAct1978
