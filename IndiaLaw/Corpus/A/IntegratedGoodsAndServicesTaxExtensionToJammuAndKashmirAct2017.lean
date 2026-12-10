import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.IntegratedGoodsAndServicesTaxExtensionToJammuAndKashmirAct2017
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(2)"]),
    ("3", ["(1)", "(2)"])]


/-- Integrated Goods and Services Tax Extension to Jammu and Kashmir Act, 2017: every section's subdivision paths. Source: India Code the-integrated-goods-and-services-tax-extension-to-jammu-and-kashmir-act-2017. -/
def index : ActIndex := {
  id := "integrated-goods-and-services-tax-extension-to-jammu-and-kashmir-act-2017", title := "Integrated Goods and Services Tax Extension to Jammu and Kashmir Act, 2017",
  sections := s1}

theorem section_count : index.sections.length = 3 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.IntegratedGoodsAndServicesTaxExtensionToJammuAndKashmirAct2017
