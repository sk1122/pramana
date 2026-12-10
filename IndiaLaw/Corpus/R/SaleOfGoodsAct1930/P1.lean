import IndiaLaw.Corpus.R.SaleOfGoodsAct1930

namespace IndiaLaw.Corpus.R.SaleOfGoodsAct1930
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"sale-of-goods-act-1930", "19", "(3)"⟩, ⟨"sale-of-goods-act-1930", "20", ""⟩, "sections 20 to 24"⟩,
  ⟨⟨"sale-of-goods-act-1930", "19", "(3)"⟩, ⟨"sale-of-goods-act-1930", "21", ""⟩, "sections 20 to 24"⟩,
  ⟨⟨"sale-of-goods-act-1930", "19", "(3)"⟩, ⟨"sale-of-goods-act-1930", "22", ""⟩, "sections 20 to 24"⟩,
  ⟨⟨"sale-of-goods-act-1930", "19", "(3)"⟩, ⟨"sale-of-goods-act-1930", "23", ""⟩, "sections 20 to 24"⟩,
  ⟨⟨"sale-of-goods-act-1930", "19", "(3)"⟩, ⟨"sale-of-goods-act-1930", "24", ""⟩, "sections 20 to 24"⟩,
  ⟨⟨"sale-of-goods-act-1930", "64A", "(1)"⟩, ⟨"sale-of-goods-act-1930", "64A", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"sale-of-goods-act-1930", "64A", "(2)"⟩, ⟨"sale-of-goods-act-1930", "64A", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SaleOfGoodsAct1930
