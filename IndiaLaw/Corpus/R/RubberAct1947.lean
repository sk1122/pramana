import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.RubberAct1947

namespace IndiaLaw.Corpus.R.RubberAct1947
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.RubberAct1947.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"rubber-act-1947", "6A", "(3)"⟩, ⟨"rubber-act-1947", "1", "(1A)"⟩, "sub-section (1A) thereof"⟩,
  ⟨⟨"rubber-act-1947", "25", "(2)(i)"⟩, ⟨"rubber-act-1947", "4", "(b)"⟩, "clauses (b) and (c) thereof"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.RubberAct1947
