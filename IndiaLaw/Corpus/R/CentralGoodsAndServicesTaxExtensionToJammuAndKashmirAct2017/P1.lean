import IndiaLaw.Corpus.R.CentralGoodsAndServicesTaxExtensionToJammuAndKashmirAct2017

namespace IndiaLaw.Corpus.R.CentralGoodsAndServicesTaxExtensionToJammuAndKashmirAct2017
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"central-goods-and-services-tax-extension-to-jammu-and-kashmir-act-2017", "2", "(2)(a)"⟩, ⟨"central-goods-and-services-tax-extension-to-jammu-and-kashmir-act-2017", "1", ""⟩, "section 1"⟩,
  ⟨⟨"central-goods-and-services-tax-extension-to-jammu-and-kashmir-act-2017", "2", "(2)(a)"⟩, ⟨"central-goods-and-services-tax-extension-to-jammu-and-kashmir-act-2017", "2", "(2)"⟩, "sub-section (2)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CentralGoodsAndServicesTaxExtensionToJammuAndKashmirAct2017
