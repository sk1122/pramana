import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CentralGoodsAndServicesTaxExtensionToJammuAndKashmirAct2017
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(c)(i)", "(2)(c)(ii)", "(2)(c)(iii)"]),
    ("3", ["(1)", "(2)"]),
    ("5", ["(i)", "(ii)"])]


/-- Central Goods and Services Tax Extension to Jammu and Kashmir Act, 2017: every section's subdivision paths. Source: India Code the-central-goods-and-services-tax-extension-to-jammu-and-kashmir-act-2017. -/
def index : ActIndex := {
  id := "central-goods-and-services-tax-extension-to-jammu-and-kashmir-act-2017", title := "Central Goods and Services Tax Extension to Jammu and Kashmir Act, 2017",
  sections := s1}

theorem section_count : index.sections.length = 4 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.CentralGoodsAndServicesTaxExtensionToJammuAndKashmirAct2017
