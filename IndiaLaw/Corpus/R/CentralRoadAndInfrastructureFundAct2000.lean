import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralRoadAndInfrastructureFundAct2000

namespace IndiaLaw.Corpus.R.CentralRoadAndInfrastructureFundAct2000
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralRoadAndInfrastructureFundAct2000.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"central-road-and-infrastructure-fund-act-2000", "10", "(2)"⟩, ⟨"central-road-and-infrastructure-fund-act-2000", "10", "(1)(viii)"⟩, "clause (viii) of sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CentralRoadAndInfrastructureFundAct2000
