import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralGoodsAndServicesTaxAct2017
import IndiaLaw.Corpus.A.CustomsAct1962
import IndiaLaw.Corpus.A.CustomsTariffAct1975
import IndiaLaw.Corpus.A.InformationTechnologyAct2000
import IndiaLaw.Corpus.A.IntegratedGoodsAndServicesTaxAct2017
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005

namespace IndiaLaw.Corpus.R.IntegratedGoodsAndServicesTaxAct2017
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralGoodsAndServicesTaxAct2017.index, IndiaLaw.Corpus.A.CustomsAct1962.index, IndiaLaw.Corpus.A.CustomsTariffAct1975.index, IndiaLaw.Corpus.A.InformationTechnologyAct2000.index, IndiaLaw.Corpus.A.IntegratedGoodsAndServicesTaxAct2017.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"integrated-goods-and-services-tax-act-2017", "2", "(20)"⟩, ⟨"special-economic-zones-act-2005", "2", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"integrated-goods-and-services-tax-act-2017", "12", "(3)(a)"⟩, ⟨"integrated-goods-and-services-tax-act-2017", "12", "(11)(c)"⟩, "clauses (a), (b) and (c)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"integrated-goods-and-services-tax-act-2017", "12", "(3)(a)"⟩, ⟨"integrated-goods-and-services-tax-act-2017", "12", "(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"integrated-goods-and-services-tax-act-2017", "13", "(2)"⟩, ⟨"integrated-goods-and-services-tax-act-2017", "13", "(9)"⟩, "sub-sections (3) to (13)"⟩,
  ⟨⟨"integrated-goods-and-services-tax-act-2017", "13", "(8)(c)"⟩, ⟨"reserve-bank-of-india-act-1934", "45", "(c)"⟩, "clause (c) of section 45"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.IntegratedGoodsAndServicesTaxAct2017
