import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AdmiraltyJurisdictionAndSettlementOfMaritimeClaimsAct2017
import IndiaLaw.Corpus.A.MarineInsuranceAct1963
import IndiaLaw.Corpus.A.TerritorialWatersContinentalShelfExclusiveEconomicZoneAndOtherMaritimeZonesAct1976

namespace IndiaLaw.Corpus.R.AdmiraltyJurisdictionAndSettlementOfMaritimeClaimsAct2017
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AdmiraltyJurisdictionAndSettlementOfMaritimeClaimsAct2017.index, IndiaLaw.Corpus.A.MarineInsuranceAct1963.index, IndiaLaw.Corpus.A.TerritorialWatersContinentalShelfExclusiveEconomicZoneAndOtherMaritimeZonesAct1976.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"admiralty-jurisdiction-and-settlement-of-maritime-claims-act-2017", "4", "(1)(v)"⟩, ⟨"marine-insurance-act-1963", "64", "(1)"⟩, "sub-section (1) of section 64"⟩,
  ⟨⟨"admiralty-jurisdiction-and-settlement-of-maritime-claims-act-2017", "4", "(1)(v)"⟩, ⟨"marine-insurance-act-1963", "66", "(2)"⟩, "sub-section (2) of section 66"⟩,
  ⟨⟨"admiralty-jurisdiction-and-settlement-of-maritime-claims-act-2017", "7", "(6)"⟩, ⟨"admiralty-jurisdiction-and-settlement-of-maritime-claims-act-2017", "7", "(1)(i)(a)"⟩, "clauses (a) and (b) of sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"admiralty-jurisdiction-and-settlement-of-maritime-claims-act-2017", "6", ""⟩, ⟨"admiralty-jurisdiction-and-settlement-of-maritime-claims-act-2017", "4", "(1)(w)"⟩, "clauses (a) to (w) of sub-section (1) of section 4"⟩,
  ⟨⟨"admiralty-jurisdiction-and-settlement-of-maritime-claims-act-2017", "7", "(6)"⟩, ⟨"admiralty-jurisdiction-and-settlement-of-maritime-claims-act-2017", "7", "(1)(b)"⟩, "clauses (a) and (b) of sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.AdmiraltyJurisdictionAndSettlementOfMaritimeClaimsAct2017
