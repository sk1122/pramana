import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.PanjabDistrictBoardsAct1883

namespace IndiaLaw.Corpus.R.PanjabDistrictBoardsAct1883
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.PanjabDistrictBoardsAct1883.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"panjab-district-boards-act-1883", "33", ""⟩, ⟨"panjab-district-boards-act-1883", "20", "(1)(c)"⟩, "clauses (c), (e), (h), (i)"⟩,
  ⟨⟨"panjab-district-boards-act-1883", "33", ""⟩, ⟨"panjab-district-boards-act-1883", "20", "(1)(e)"⟩, "clauses (c), (e), (h), (i)"⟩,
  ⟨⟨"panjab-district-boards-act-1883", "55", "(r)"⟩, ⟨"panjab-district-boards-act-1883", "50", "(2)"⟩, "clause (2)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"panjab-district-boards-act-1883", "33", ""⟩, ⟨"panjab-district-boards-act-1883", "33", "(h)"⟩, "clauses (c), (e), (h), (i)"⟩,
  ⟨⟨"panjab-district-boards-act-1883", "33", ""⟩, ⟨"panjab-district-boards-act-1883", "33", "(i)"⟩, "clauses (c), (e), (h), (i)"⟩,
  ⟨⟨"panjab-district-boards-act-1883", "35", "(h)"⟩, ⟨"panjab-district-boards-act-1883", "35", "(i)"⟩, "clause (i)"⟩,
  ⟨⟨"panjab-district-boards-act-1883", "55", "(a)"⟩, ⟨"panjab-district-boards-act-1883", "55", "(2)"⟩, "clause (2)"⟩,
  ⟨⟨"panjab-district-boards-act-1883", "55", "(r)"⟩, ⟨"panjab-district-boards-act-1883", "55", "(2)"⟩, "clause (2)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.PanjabDistrictBoardsAct1883
