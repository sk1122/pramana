import IndiaLaw.Corpus.R.LotteriesRegulationAct1998

namespace IndiaLaw.Corpus.R.LotteriesRegulationAct1998
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"lotteries-regulation-act-1998", "3", ""⟩, ⟨"lotteries-regulation-act-1998", "4", ""⟩, "section 4"⟩,
  ⟨⟨"lotteries-regulation-act-1998", "6", ""⟩, ⟨"lotteries-regulation-act-1998", "4", ""⟩, "section 4"⟩,
  ⟨⟨"lotteries-regulation-act-1998", "6", ""⟩, ⟨"lotteries-regulation-act-1998", "5", ""⟩, "section 5"⟩,
  ⟨⟨"lotteries-regulation-act-1998", "7", "(2)"⟩, ⟨"lotteries-regulation-act-1998", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"lotteries-regulation-act-1998", "9", "(2)"⟩, ⟨"lotteries-regulation-act-1998", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"lotteries-regulation-act-1998", "12", "(2)(a)"⟩, ⟨"lotteries-regulation-act-1998", "4", "(f)"⟩, "clause (f) of section 4"⟩,
  ⟨⟨"lotteries-regulation-act-1998", "12", "(2)(b)"⟩, ⟨"lotteries-regulation-act-1998", "4", "(i)"⟩, "clause (i) of section 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.LotteriesRegulationAct1998
