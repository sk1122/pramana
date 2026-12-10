import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NorthernIndiaCanalAndDrainageAct1873

namespace IndiaLaw.Corpus.R.NorthernIndiaCanalAndDrainageAct1873
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NorthernIndiaCanalAndDrainageAct1873.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"northern-india-canal-and-drainage-act-1873", "30", "(2)(a)"⟩, ⟨"northern-india-canal-and-drainage-act-1873", "30", "(b)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"northern-india-canal-and-drainage-act-1873", "36", "(2)"⟩, ⟨"northern-india-canal-and-drainage-act-1873", "36", "(1)(ii)"⟩, "clause (ii) of sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NorthernIndiaCanalAndDrainageAct1873
