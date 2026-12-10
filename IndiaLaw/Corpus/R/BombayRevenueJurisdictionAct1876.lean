import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BombayRevenueJurisdictionAct1876

namespace IndiaLaw.Corpus.R.BombayRevenueJurisdictionAct1876
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BombayRevenueJurisdictionAct1876.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"bombay-revenue-jurisdiction-act-1876", "5", "(c)"⟩, ⟨"bombay-revenue-jurisdiction-act-1876", "5", "(g)"⟩, "clause (g)"⟩,
  ⟨⟨"bombay-revenue-jurisdiction-act-1876", "16", "(a)"⟩, ⟨"bombay-revenue-jurisdiction-act-1876", "16", "(b)"⟩, "clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.BombayRevenueJurisdictionAct1876
