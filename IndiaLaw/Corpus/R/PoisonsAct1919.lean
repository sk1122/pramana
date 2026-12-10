import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.PoisonsAct1919

namespace IndiaLaw.Corpus.R.PoisonsAct1919
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.PoisonsAct1919.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"poisons-act-1919", "8", "(1)(a)"⟩, ⟨"poisons-act-1919", "4", ""⟩, "section 2, or 2 3 4 5"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.PoisonsAct1919
