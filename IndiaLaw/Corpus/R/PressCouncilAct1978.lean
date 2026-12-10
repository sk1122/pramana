import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.PressCouncilAct1978

namespace IndiaLaw.Corpus.R.PressCouncilAct1978
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.PressCouncilAct1978.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"press-council-act-1978", "5", "(4)"⟩, ⟨"press-council-act-1978", "5", "(3)(a)"⟩, "clause (a), clause (b) or clause (c)"⟩,
  ⟨⟨"press-council-act-1978", "5", "(4)"⟩, ⟨"press-council-act-1978", "5", "(3)(b)"⟩, "clause (a), clause (b) or clause (c)"⟩,
  ⟨⟨"press-council-act-1978", "5", "(4)"⟩, ⟨"press-council-act-1978", "5", "(3)(c)"⟩, "clause (a), clause (b) or clause (c)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"press-council-act-1978", "25", "(2)(f)"⟩, ⟨"press-council-act-1978", "15", "(1)(f)"⟩, "clause (f) of sub-section (1) of section 15"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PressCouncilAct1978
