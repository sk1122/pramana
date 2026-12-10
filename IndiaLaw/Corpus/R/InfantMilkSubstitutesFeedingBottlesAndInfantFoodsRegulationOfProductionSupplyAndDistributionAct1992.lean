import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.FoodSafetyAndStandardsAct2006
import IndiaLaw.Corpus.A.InfantMilkSubstitutesFeedingBottlesAndInfantFoodsRegulationOfProductionSupplyAndDistributionAct1992

namespace IndiaLaw.Corpus.R.InfantMilkSubstitutesFeedingBottlesAndInfantFoodsRegulationOfProductionSupplyAndDistributionAct1992
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.FoodSafetyAndStandardsAct2006.index, IndiaLaw.Corpus.A.InfantMilkSubstitutesFeedingBottlesAndInfantFoodsRegulationOfProductionSupplyAndDistributionAct1992.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"infant-milk-substitutes-feeding-bottles-and-infant-foods-regulation-of-production-supply-and-distribution-act-1992", "24", ""⟩, ⟨"infant-milk-substitutes-feeding-bottles-and-infant-foods-regulation-of-production-supply-and-distribution-act-1992", "21", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 21"⟩,
  ⟨⟨"infant-milk-substitutes-feeding-bottles-and-infant-foods-regulation-of-production-supply-and-distribution-act-1992", "26", "(2)(d)"⟩, ⟨"infant-milk-substitutes-feeding-bottles-and-infant-foods-regulation-of-production-supply-and-distribution-act-1992", "6", "(2)(d)"⟩, "clause (d) of sub-section (2) of section 6"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.InfantMilkSubstitutesFeedingBottlesAndInfantFoodsRegulationOfProductionSupplyAndDistributionAct1992
