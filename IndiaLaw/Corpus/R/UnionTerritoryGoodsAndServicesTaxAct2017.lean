import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralSalesTaxAct1956
import IndiaLaw.Corpus.A.UnionTerritoryGoodsAndServicesTaxAct2017

namespace IndiaLaw.Corpus.R.UnionTerritoryGoodsAndServicesTaxAct2017
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralSalesTaxAct1956.index, IndiaLaw.Corpus.A.UnionTerritoryGoodsAndServicesTaxAct2017.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"union-territory-goods-and-services-tax-act-2017", "2", "(8)(v)"⟩, ⟨"union-territory-goods-and-services-tax-act-2017", "2", "(vi)"⟩, "sub-clauses (i) to (vi)"⟩,
  ⟨⟨"union-territory-goods-and-services-tax-act-2017", "9B", ""⟩, ⟨"union-territory-goods-and-services-tax-act-2017", "9", "(c)"⟩, "clause (c) of section 9"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.UnionTerritoryGoodsAndServicesTaxAct2017
