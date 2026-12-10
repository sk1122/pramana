import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ProvincialInsolvencyAct1920

namespace IndiaLaw.Corpus.R.ProvincialInsolvencyAct1920
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ProvincialInsolvencyAct1920.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"provincial-insolvency-act-1920", "82", "(2)"⟩, ⟨"provincial-insolvency-act-1920", "3", "(1)"⟩, "sub-sections (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"provincial-insolvency-act-1920", "9", "(1)(a)"⟩, ⟨"provincial-insolvency-act-1920", "9", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"provincial-insolvency-act-1920", "10", "(2)"⟩, ⟨"provincial-insolvency-act-1920", "10", "(aa)"⟩, "clause (aa)"⟩,
  ⟨⟨"provincial-insolvency-act-1920", "21", ""⟩, ⟨"provincial-insolvency-act-1920", "21", "(2)"⟩, "clause (2) or clause (3)"⟩,
  ⟨⟨"provincial-insolvency-act-1920", "21", ""⟩, ⟨"provincial-insolvency-act-1920", "21", "(3)"⟩, "clause (2) or clause (3)"⟩,
  ⟨⟨"provincial-insolvency-act-1920", "57", "(3)"⟩, ⟨"provincial-insolvency-act-1920", "56", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 56"⟩,
  ⟨⟨"provincial-insolvency-act-1920", "79", "(2)"⟩, ⟨"provincial-insolvency-act-1920", "79", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"provincial-insolvency-act-1920", "82", "(2)"⟩, ⟨"provincial-insolvency-act-1920", "82", "(4)"⟩, "sub-section (1) and sub-section (4)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ProvincialInsolvencyAct1920
