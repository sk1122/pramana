import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.Bnss
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.MajorPortAuthoritiesAct2021
import IndiaLaw.Corpus.A.MerchantShippingAct2025
import IndiaLaw.Corpus.A.TerritorialWatersContinentalShelfExclusiveEconomicZoneAndOtherMaritimeZonesAct1976

namespace IndiaLaw.Corpus.R.MerchantShippingAct2025
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.Bnss.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.MajorPortAuthoritiesAct2021.index, IndiaLaw.Corpus.A.MerchantShippingAct2025.index, IndiaLaw.Corpus.A.TerritorialWatersContinentalShelfExclusiveEconomicZoneAndOtherMaritimeZonesAct1976.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"merchant-shipping-act-2025", "280", "(2)(f)"⟩, ⟨"merchant-shipping-act-2025", "266", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"merchant-shipping-act-2025", "281", "(2)"⟩, ⟨"merchant-shipping-act-2025", "62", "(6)(e)"⟩, "clause (e) or (f)"⟩,
  ⟨⟨"merchant-shipping-act-2025", "281", "(2)"⟩, ⟨"merchant-shipping-act-2025", "62", "(6)(f)"⟩, "clause (e) or (f)"⟩,
  ⟨⟨"merchant-shipping-act-2025", "281", "(2)"⟩, ⟨"merchant-shipping-act-2025", "98", "(1)(a)"⟩, "clause (a) of sub-section (1)"⟩,
  ⟨⟨"merchant-shipping-act-2025", "281", "(2)"⟩, ⟨"merchant-shipping-act-2025", "99", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"merchant-shipping-act-2025", "281", "(3)"⟩, ⟨"merchant-shipping-act-2025", "281", "(2)(c)"⟩, "clause (c)"⟩,
  ⟨⟨"merchant-shipping-act-2025", "281", "(3)"⟩, ⟨"merchant-shipping-act-2025", "99", "(1)(e)"⟩, "clause (e) of sub-section (1)"⟩,
  ⟨⟨"merchant-shipping-act-2025", "281", "(3)"⟩, ⟨"merchant-shipping-act-2025", "99", "(1)(f)"⟩, "clause (f) of sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"merchant-shipping-act-2025", "3", "(2)(a)"⟩, ⟨"merchant-shipping-act-2025", "3", "(d)"⟩, "sub-clause (d)"⟩,
  ⟨⟨"merchant-shipping-act-2025", "33", ""⟩, ⟨"merchant-shipping-act-2025", "9", "(1)"⟩, "sub-section (1) of section 9"⟩,
  ⟨⟨"merchant-shipping-act-2025", "44", "(2)(v)"⟩, ⟨"merchant-shipping-act-2025", "28", "(d)"⟩, "clause (d) of section 28"⟩,
  ⟨⟨"merchant-shipping-act-2025", "63", "(2)(a)"⟩, ⟨"merchant-shipping-act-2025", "63", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"merchant-shipping-act-2025", "80", "(6)"⟩, ⟨"merchant-shipping-act-2025", "80", "(5)(b)"⟩, "clause (b) of sub-section (5)"⟩,
  ⟨⟨"merchant-shipping-act-2025", "152", "(2)(d)"⟩, ⟨"merchant-shipping-act-2025", "147", "(k)"⟩, "clause (k) of section 147"⟩,
  ⟨⟨"merchant-shipping-act-2025", "260", "(2)(a)"⟩, ⟨"merchant-shipping-act-2025", "237", "(q)"⟩, "clause (q) of section 237"⟩,
  ⟨⟨"merchant-shipping-act-2025", "281", "(2)"⟩, ⟨"merchant-shipping-act-2025", "89", "(14)(b)"⟩, "clause (b) of sub-section (14) of section 89"⟩,
  ⟨⟨"merchant-shipping-act-2025", "281", "(2)"⟩, ⟨"merchant-shipping-act-2025", "281", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"merchant-shipping-act-2025", "281", "(3)"⟩, ⟨"merchant-shipping-act-2025", "281", "(1)(d)"⟩, "clause (d) of sub-section (1)"⟩,
  ⟨⟨"merchant-shipping-act-2025", "319", "(2)(h)"⟩, ⟨"merchant-shipping-act-2025", "307", "(5)(h)"⟩, "clause (h) of sub-section (5) of section 307"⟩,
  ⟨⟨"merchant-shipping-act-2025", "319", "(2)(i)"⟩, ⟨"merchant-shipping-act-2025", "307", "/expl1"⟩, "the Explanation to section 307"⟩,
  ⟨⟨"merchant-shipping-act-2025", "319", "(2)(m)"⟩, ⟨"merchant-shipping-act-2025", "315", "(2)(b)"⟩, "clause (a) and clause (b) of sub-section (2) of section 315"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.MerchantShippingAct2025
