import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.PreventionOfBlackmarketingAndMaintenanceOfSuppliesOfEssentialCommoditiesAct1980

namespace IndiaLaw.Corpus.R.PreventionOfBlackmarketingAndMaintenanceOfSuppliesOfEssentialCommoditiesAct1980
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.PreventionOfBlackmarketingAndMaintenanceOfSuppliesOfEssentialCommoditiesAct1980.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"prevention-of-blackmarketing-and-maintenance-of-supplies-of-essential-commodities-act-1980", "5", "(a)"⟩, ⟨"prevention-of-blackmarketing-and-maintenance-of-supplies-of-essential-commodities-act-1980", "5", "(b)"⟩, "clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PreventionOfBlackmarketingAndMaintenanceOfSuppliesOfEssentialCommoditiesAct1980
