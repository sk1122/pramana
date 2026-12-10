import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.PresidencyTownsInsolvencyAct1909

namespace IndiaLaw.Corpus.R.PresidencyTownsInsolvencyAct1909
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.PresidencyTownsInsolvencyAct1909.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"presidency-towns-insolvency-act-1909", "30", ""⟩, ⟨"presidency-towns-insolvency-act-1909", "23", "(1)"⟩, "sub-sections (1) and (3)"⟩,
  ⟨⟨"presidency-towns-insolvency-act-1909", "30", ""⟩, ⟨"presidency-towns-insolvency-act-1909", "23", "(3)"⟩, "sub-sections (1) and (3)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"presidency-towns-insolvency-act-1909", "12", "(1)(a)"⟩, ⟨"presidency-towns-insolvency-act-1909", "12", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"presidency-towns-insolvency-act-1909", "52", "(2)(b)"⟩, ⟨"presidency-towns-insolvency-act-1909", "52", "(c)"⟩, "clause (c)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PresidencyTownsInsolvencyAct1909
