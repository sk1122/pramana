import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralExciseAct1944
import IndiaLaw.Corpus.A.CustomsAct1962
import IndiaLaw.Corpus.A.CustomsTariffAct1975
import IndiaLaw.Corpus.A.IntegratedGoodsAndServicesTaxAct2017
import IndiaLaw.Corpus.A.KhadiAndVillageIndustriesCommissionAct1956
import IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005

namespace IndiaLaw.Corpus.R.CustomsTariffAct1975
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralExciseAct1944.index, IndiaLaw.Corpus.A.CustomsAct1962.index, IndiaLaw.Corpus.A.CustomsTariffAct1975.index, IndiaLaw.Corpus.A.IntegratedGoodsAndServicesTaxAct2017.index, IndiaLaw.Corpus.A.KhadiAndVillageIndustriesCommissionAct1956.index, IndiaLaw.Corpus.A.SpecialEconomicZonesAct2005.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"customs-tariff-act-1975", "3", "(2)(i)(c)"⟩, ⟨"customs-act-1962", "9", ""⟩, "section 9"⟩,
  ⟨⟨"customs-tariff-act-1975", "3", "(6)(i)(c)"⟩, ⟨"customs-act-1962", "9", ""⟩, "section 9"⟩,
  ⟨⟨"customs-tariff-act-1975", "4", "(1)"⟩, ⟨"customs-act-1962", "25", "(2)"⟩, "sub-section (2)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"customs-tariff-act-1975", "3", "(2)(i)(b)"⟩, ⟨"customs-tariff-act-1975", "8B", ""⟩, "sections 8B and 8C"⟩,
  ⟨⟨"customs-tariff-act-1975", "3", "(2)(i)(b)"⟩, ⟨"customs-tariff-act-1975", "8C", ""⟩, "sections 8B and 8C"⟩,
  ⟨⟨"customs-tariff-act-1975", "3", "(6)"⟩, ⟨"customs-act-1962", "3", ""⟩, "sub-section (2)"⟩,
  ⟨⟨"customs-tariff-act-1975", "3", "(6)(i)(b)"⟩, ⟨"customs-tariff-act-1975", "8B", ""⟩, "sections 8B and 8C"⟩,
  ⟨⟨"customs-tariff-act-1975", "3", "(6)(i)(b)"⟩, ⟨"customs-tariff-act-1975", "8C", ""⟩, "sections 8B and 8C"⟩,
  ⟨⟨"customs-tariff-act-1975", "3", "(8A)(a)"⟩, ⟨"customs-tariff-act-1975", "3", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"customs-tariff-act-1975", "3", "(10A)(a)"⟩, ⟨"customs-tariff-act-1975", "3", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"customs-tariff-act-1975", "8A", "(6)(i)(a)"⟩, ⟨"customs-tariff-act-1975", "3", "(1)/expl2"⟩, "clause (i) of Explanation 2 to sub-section (1) of section 3"⟩,
  ⟨⟨"customs-tariff-act-1975", "8A", "(2A)(i)(a)"⟩, ⟨"customs-tariff-act-1975", "3", "(1)/expl2"⟩, "clause (i) of Explanation 2 to sub-section (1) of section 3"⟩,
  ⟨⟨"customs-tariff-act-1975", "9A", "(2A)(i)(a)"⟩, ⟨"customs-tariff-act-1975", "3", "(1)/expl2"⟩, "clause (i) of Explanation 2 to sub-section (1) of section 3"⟩,
  ⟨⟨"customs-tariff-act-1975", "9AA", "(1)"⟩, ⟨"customs-tariff-act-1975", "9A", "(1)/expl1"⟩, "the Explanation to sub-section (1) of section 9A"⟩,
  ⟨⟨"customs-tariff-act-1975", "9AA", "(1)"⟩, ⟨"customs-tariff-act-1975", "9AA", "(2)(ii)"⟩, "clause (ii) of sub-section (2)"⟩,
  ⟨⟨"customs-tariff-act-1975", "9B", "(1)"⟩, ⟨"customs-tariff-act-1975", "9", ""⟩, "section 9 or section 9A"⟩,
  ⟨⟨"customs-tariff-act-1975", "9B", "(1)(b)(i)"⟩, ⟨"customs-tariff-act-1975", "9", ""⟩, "section 9 or section 9A"⟩,
  ⟨⟨"customs-tariff-act-1975", "9B", "(1)(b)(ii)"⟩, ⟨"customs-tariff-act-1975", "9B", "(b)(iii)"⟩, "sub-clauses (ii) and (iii) of clause (b)"⟩,
  ⟨⟨"customs-tariff-act-1975", "9B", "(1)(c)(i)"⟩, ⟨"customs-tariff-act-1975", "9", ""⟩, "section 9"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 8 := by decide +kernel

end IndiaLaw.Corpus.R.CustomsTariffAct1975
