import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralExciseAct1944
import IndiaLaw.Corpus.A.CustomsAct1962
import IndiaLaw.Corpus.A.ForeignTradeDevelopmentAndRegulationAct1992

namespace IndiaLaw.Corpus.R.ForeignTradeDevelopmentAndRegulationAct1992
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralExciseAct1944.index, IndiaLaw.Corpus.A.CustomsAct1962.index, IndiaLaw.Corpus.A.ForeignTradeDevelopmentAndRegulationAct1992.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"foreign-trade-development-and-regulation-act-1992", "11", "(5)(a)"⟩, ⟨"foreign-trade-development-and-regulation-act-1992", "11", "(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"foreign-trade-development-and-regulation-act-1992", "11", "(5)(a)"⟩, ⟨"foreign-trade-development-and-regulation-act-1992", "11", "(c)"⟩, "clauses (a), (b) and (c)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ForeignTradeDevelopmentAndRegulationAct1992
