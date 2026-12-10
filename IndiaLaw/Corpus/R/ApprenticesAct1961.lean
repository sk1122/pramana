import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ApprenticesAct1961

namespace IndiaLaw.Corpus.R.ApprenticesAct1961
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ApprenticesAct1961.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"apprentices-act-1961", "2", "(a)"⟩, ⟨"apprentices-act-1961", "24", "(1)"⟩, "sub-clause (1)"⟩,
  ⟨⟨"apprentices-act-1961", "37", "(3)(a)"⟩, ⟨"apprentices-act-1961", "2", "(e)"⟩, "clause (e)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"apprentices-act-1961", "2", "(r)"⟩, ⟨"apprentices-act-1961", "2", "(aa)"⟩, "clause (aa)"⟩,
  ⟨⟨"apprentices-act-1961", "37", "(3)(b)"⟩, ⟨"apprentices-act-1961", "37", "(k)"⟩, "clause (k)"⟩,
  ⟨⟨"apprentices-act-1961", "37", "(3)(d)"⟩, ⟨"apprentices-act-1961", "37", "(n)"⟩, "clause (n)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ApprenticesAct1961
