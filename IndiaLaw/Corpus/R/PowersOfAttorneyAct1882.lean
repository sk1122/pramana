import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.PowersOfAttorneyAct1882

namespace IndiaLaw.Corpus.R.PowersOfAttorneyAct1882
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.PowersOfAttorneyAct1882.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"powers-of-attorney-act-1882", "4", "(a)"⟩, ⟨"powers-of-attorney-act-1882", "4", "(b)"⟩, "clauses (a), (b) and (c)"⟩,
  ⟨⟨"powers-of-attorney-act-1882", "4", "(a)"⟩, ⟨"powers-of-attorney-act-1882", "4", "(c)"⟩, "clauses (a), (b) and (c)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PowersOfAttorneyAct1882
