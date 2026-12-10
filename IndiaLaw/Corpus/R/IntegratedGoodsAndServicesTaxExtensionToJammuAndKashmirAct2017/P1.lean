import IndiaLaw.Corpus.R.IntegratedGoodsAndServicesTaxExtensionToJammuAndKashmirAct2017

namespace IndiaLaw.Corpus.R.IntegratedGoodsAndServicesTaxExtensionToJammuAndKashmirAct2017
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"integrated-goods-and-services-tax-extension-to-jammu-and-kashmir-act-2017", "2", "(2)"⟩, ⟨"integrated-goods-and-services-tax-extension-to-jammu-and-kashmir-act-2017", "1", ""⟩, "section 1"⟩,
  ⟨⟨"integrated-goods-and-services-tax-extension-to-jammu-and-kashmir-act-2017", "2", "(2)"⟩, ⟨"integrated-goods-and-services-tax-extension-to-jammu-and-kashmir-act-2017", "2", "(2)"⟩, "sub-section (2)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IntegratedGoodsAndServicesTaxExtensionToJammuAndKashmirAct2017
