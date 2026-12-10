import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.PondicherryExtensionOfLawsAct1968

namespace IndiaLaw.Corpus.R.PondicherryExtensionOfLawsAct1968
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.PondicherryExtensionOfLawsAct1968.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", "(iii)"⟩, ⟨"pondicherry-extension-of-laws-act-1968", "7", "(2)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", "(2)(b)"⟩, ⟨"pondicherry-extension-of-laws-act-1968", "3", "(1)"⟩, "sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", "(2)"⟩, ⟨"pondicherry-extension-of-laws-act-1968", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", "(2)"⟩, ⟨"pondicherry-extension-of-laws-act-1968", "7", "(25)"⟩, "clause (25)"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", "(2)(b)"⟩, ⟨"pondicherry-extension-of-laws-act-1968", "7", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", "(2)(b)"⟩, ⟨"pondicherry-extension-of-laws-act-1968", "7", "(e)"⟩, "clause (e)"⟩,
  ⟨⟨"pondicherry-extension-of-laws-act-1968", "7", "(2)(b)(iv)"⟩, ⟨"pondicherry-extension-of-laws-act-1968", "7", "(d)"⟩, "clause (d)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PondicherryExtensionOfLawsAct1968
