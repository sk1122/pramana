import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.PrisonsAct1894

namespace IndiaLaw.Corpus.R.PrisonsAct1894
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.PrisonsAct1894.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"prisons-act-1894", "58", "(2)"⟩, ⟨"prisons-act-1894", "59", "(1)"⟩, "sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"prisons-act-1894", "7", "(2)"⟩, ⟨"prisons-act-1894", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"prisons-act-1894", "15", ""⟩, ⟨"prisons-act-1894", "15", "(7)"⟩, "clause (7)"⟩,
  ⟨⟨"prisons-act-1894", "46", ""⟩, ⟨"prisons-act-1894", "46", "(9)"⟩, "clause (9)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PrisonsAct1894
