import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralProvincesTenancyAct1898

namespace IndiaLaw.Corpus.R.CentralProvincesTenancyAct1898
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralProvincesTenancyAct1898.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"central-provinces-tenancy-act-1898", "18", "(2)"⟩, ⟨"central-provinces-tenancy-act-1898", "18", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"central-provinces-tenancy-act-1898", "89", ""⟩, ⟨"central-provinces-tenancy-act-1898", "89", "(1)"⟩, "clause (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.CentralProvincesTenancyAct1898
