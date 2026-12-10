import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralGoodsAndServicesTaxExtensionToJammuAndKashmirAct2017

namespace IndiaLaw.Corpus.R.CentralGoodsAndServicesTaxExtensionToJammuAndKashmirAct2017
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralGoodsAndServicesTaxExtensionToJammuAndKashmirAct2017.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"central-goods-and-services-tax-extension-to-jammu-and-kashmir-act-2017", "2", "(2)(c)"⟩, ⟨"central-goods-and-services-tax-extension-to-jammu-and-kashmir-act-2017", "2", "(6)"⟩, "sub-section (6)"⟩,
  ⟨⟨"central-goods-and-services-tax-extension-to-jammu-and-kashmir-act-2017", "5", "(ii)"⟩, ⟨"central-goods-and-services-tax-extension-to-jammu-and-kashmir-act-2017", "22", "/expl1"⟩, "Explanation to section 22"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.CentralGoodsAndServicesTaxExtensionToJammuAndKashmirAct2017
