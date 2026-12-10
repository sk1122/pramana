import IndiaLaw.Corpus.R.CarriageOfGoodsBySeaAct2025

namespace IndiaLaw.Corpus.R.CarriageOfGoodsBySeaAct2025
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"carriage-of-goods-by-sea-act-2025", "9", "(2)"⟩, ⟨"carriage-of-goods-by-sea-act-2025", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"carriage-of-goods-by-sea-act-2025", "12", "(2)"⟩, ⟨"carriage-of-goods-by-sea-act-2025", "12", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"carriage-of-goods-by-sea-act-2025", "12", "(4)"⟩, ⟨"carriage-of-goods-by-sea-act-2025", "12", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"carriage-of-goods-by-sea-act-2025", "12", "(4)"⟩, ⟨"general-clauses-act-1897", "6", ""⟩, "section 6 of the General Clauses Act, 1897"⟩,
  ⟨⟨"carriage-of-goods-by-sea-act-2025", "12", "(4)"⟩, ⟨"carriage-of-goods-by-sea-act-2025", "3", ""⟩, "sections 3, 5 and 9"⟩,
  ⟨⟨"carriage-of-goods-by-sea-act-2025", "12", "(4)"⟩, ⟨"carriage-of-goods-by-sea-act-2025", "5", ""⟩, "sections 3, 5 and 9"⟩,
  ⟨⟨"carriage-of-goods-by-sea-act-2025", "12", "(4)"⟩, ⟨"carriage-of-goods-by-sea-act-2025", "9", ""⟩, "sections 3, 5 and 9"⟩,
  ⟨⟨"carriage-of-goods-by-sea-act-2025", "12", "(4)"⟩, ⟨"carriage-of-goods-by-sea-act-2025", "12", "(4)(a)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"carriage-of-goods-by-sea-act-2025", "12", "(4)"⟩, ⟨"carriage-of-goods-by-sea-act-2025", "12", "(4)(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"carriage-of-goods-by-sea-act-2025", "12", "(4)"⟩, ⟨"carriage-of-goods-by-sea-act-2025", "12", "(4)(c)"⟩, "clauses (a), (b) and (c)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CarriageOfGoodsBySeaAct2025
