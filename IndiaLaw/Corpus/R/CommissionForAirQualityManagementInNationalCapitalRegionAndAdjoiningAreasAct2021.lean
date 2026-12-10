import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CommissionForAirQualityManagementInNationalCapitalRegionAndAdjoiningAreasAct2021
import IndiaLaw.Corpus.A.EnvironmentProtectionAct1986
import IndiaLaw.Corpus.A.NationalCapitalRegionPlanningBoardAct1985

namespace IndiaLaw.Corpus.R.CommissionForAirQualityManagementInNationalCapitalRegionAndAdjoiningAreasAct2021
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CommissionForAirQualityManagementInNationalCapitalRegionAndAdjoiningAreasAct2021.index, IndiaLaw.Corpus.A.EnvironmentProtectionAct1986.index, IndiaLaw.Corpus.A.NationalCapitalRegionPlanningBoardAct1985.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"commission-for-air-quality-management-in-national-capital-region-and-adjoining-areas-act-2021", "12", "(2)(b)"⟩, ⟨"commission-for-air-quality-management-in-national-capital-region-and-adjoining-areas-act-2021", "12", "(6)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"commission-for-air-quality-management-in-national-capital-region-and-adjoining-areas-act-2021", "12", "(2)(c)"⟩, ⟨"commission-for-air-quality-management-in-national-capital-region-and-adjoining-areas-act-2021", "12", "(6)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"commission-for-air-quality-management-in-national-capital-region-and-adjoining-areas-act-2021", "12", "(2)(d)"⟩, ⟨"commission-for-air-quality-management-in-national-capital-region-and-adjoining-areas-act-2021", "12", "(6)(a)"⟩, "clause (a)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"commission-for-air-quality-management-in-national-capital-region-and-adjoining-areas-act-2021", "4", "(1)(e)"⟩, ⟨"commission-for-air-quality-management-in-national-capital-region-and-adjoining-areas-act-2021", "3", "(d)"⟩, "clause (d) thereof"⟩,
  ⟨⟨"commission-for-air-quality-management-in-national-capital-region-and-adjoining-areas-act-2021", "25", "(2)(c)"⟩, ⟨"commission-for-air-quality-management-in-national-capital-region-and-adjoining-areas-act-2021", "8", "(1)"⟩, "sub-section (1) of section 8"⟩,
  ⟨⟨"commission-for-air-quality-management-in-national-capital-region-and-adjoining-areas-act-2021", "25", "(2)(g)"⟩, ⟨"commission-for-air-quality-management-in-national-capital-region-and-adjoining-areas-act-2021", "12", "(4)(c)(i)"⟩, "sub-clause (i) of clause (c), of sub-section (4) of section 12"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CommissionForAirQualityManagementInNationalCapitalRegionAndAdjoiningAreasAct2021
